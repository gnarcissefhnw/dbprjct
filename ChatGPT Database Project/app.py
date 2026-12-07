
from flask import Flask, render_template, request, jsonify
from collections import Counter
import mysql.connector
import os

app = Flask(__name__)


# Connect to the MySQL database
def get_db_connection():
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=int(os.getenv("DB_PORT", "3306")),
        user=os.getenv("DB_USER", "clinical_web_user"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv(
            "DB_NAME",
            "clinical_research_etl_db"
        )
    )


# Retrieve database statistics
def get_statistics():
    connection = get_db_connection()
    cursor = connection.cursor()

    tables = {
        "Patients": "patients",
        "Clinical Visits": "visits",
        "Clinical Staff": "staff",
        "Diagnoses": "diagnoses",
        "Medications": "medications",
        "Treatment Protocols": "protocols",
        "GDC Cancer Cases": "gdc_cases",
        "UniProt Proteins": "cancer_proteins"
    }

    statistics = {}

    try:
        for label, table in tables.items():
            cursor.execute(f"SELECT COUNT(*) FROM `{table}`")
            statistics[label] = cursor.fetchone()[0]

        cursor.execute("SHOW TABLES")
        statistics["Database Tables"] = len(cursor.fetchall())

    finally:
        cursor.close()
        connection.close()

    return statistics


# Home page
@app.route("/")
def home():
    statistics = get_statistics()

    return render_template(
        "index.html",
        statistics=statistics
    )


# Search the research database
def search_database(search="", category="all"):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    cases = []
    proteins = []

    search_term = f"%{search}%"

    try:

        # Search GDC cancer cases
        if category in ["all", "cases"]:

            cursor.execute("""
                SELECT gdc_case_id,
                       project_id,
                       primary_site,
                       disease_type
                FROM gdc_cases
                WHERE gdc_case_id LIKE %s
                   OR project_id LIKE %s
                   OR primary_site LIKE %s
                   OR disease_type LIKE %s
                ORDER BY disease_type
            """, (
                search_term,
                search_term,
                search_term,
                search_term
            ))

            cases = cursor.fetchall()

        # Search UniProt proteins
        if category in ["all", "proteins"]:

            cursor.execute("""
                SELECT uniprot_id,
                       gene_name,
                       protein_name,
                       organism,
                       protein_function
                FROM cancer_proteins
                WHERE uniprot_id LIKE %s
                   OR gene_name LIKE %s
                   OR protein_name LIKE %s
                   OR organism LIKE %s
                   OR protein_function LIKE %s
                ORDER BY gene_name
            """, (
                search_term,
                search_term,
                search_term,
                search_term,
                search_term
            ))

            proteins = cursor.fetchall()

    finally:
        cursor.close()
        connection.close()

    return cases, proteins


# Search results page
@app.route("/results")
def results():

    search = request.args.get("search", "").strip()
    category = request.args.get("category", "all")

    if category not in ["all", "cases", "proteins"]:
        category = "all"

    cases, proteins = search_database(search, category)

    total_results = len(cases) + len(proteins)

    # Calculate statistics for future charts
    disease_statistics = dict(Counter(
        case["disease_type"] or "Unknown"
        for case in cases
    ))

    protein_statistics = dict(Counter(
        protein["gene_name"] or "Unknown"
        for protein in proteins
    ))

    return render_template(
        "results.html",
        search=search,
        category=category,
        cases=cases,
        proteins=proteins,
        total_results=total_results,
        disease_statistics=disease_statistics,
        protein_statistics=protein_statistics
    )
# About page
@app.route("/about")
def about():
    return render_template("about.html")


# Help page
@app.route("/help")
def help_page():
    return render_template("help.html")


# Contact page
@app.route("/contact")
def contact():
    return render_template("contact.html")


# RESTful API documentation page
@app.route("/api")
def api_documentation():
    return render_template("api.html")


# API: Database statistics
@app.route("/api/statistics", methods=["GET"])
def api_statistics():

    return jsonify(get_statistics())


# API: GDC cancer cases
@app.route("/api/cases", methods=["GET"])
def api_cases():

    search = request.args.get("search", "").strip()

    cases, proteins = search_database(search, "cases")

    return jsonify({
        "data_source": "GDC",
        "search": search,
        "total_results": len(cases),
        "results": cases
    })


# API: UniProt proteins
@app.route("/api/proteins", methods=["GET"])
def api_proteins():

    search = request.args.get("search", "").strip()
    gene = request.args.get("gene", "").strip()

    cases, proteins = search_database(search, "proteins")

    if gene:
        proteins = [
            protein for protein in proteins
            if (protein["gene_name"] or "").lower() == gene.lower()
        ]

    return jsonify({
        "data_source": "UniProt",
        "search": search,
        "gene": gene,
        "total_results": len(proteins),
        "results": proteins
    })


# API: Search both databases
@app.route("/api/search", methods=["GET"])
def api_search():

    search = request.args.get("search", "").strip()

    cases, proteins = search_database(search, "all")

    return jsonify({
        "search": search,
        "total_results": len(cases) + len(proteins),
        "gdc_cases": cases,
        "uniprot_proteins": proteins
    })


# API: Retrieve an individual GDC case
@app.route("/api/cases/<case_id>", methods=["GET"])
def api_case_details(case_id):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    try:
        cursor.execute("""
            SELECT gdc_case_id,
                   project_id,
                   primary_site,
                   disease_type
            FROM gdc_cases
            WHERE gdc_case_id = %s
        """, (case_id,))

        case = cursor.fetchone()

    finally:
        cursor.close()
        connection.close()

    if case is None:
        return jsonify({
            "error": "GDC case not found"
        }), 404

    return jsonify(case)


# API: Retrieve an individual UniProt protein
@app.route("/api/proteins/<uniprot_id>", methods=["GET"])
def api_protein_details(uniprot_id):

    connection = get_db_connection()
    cursor = connection.cursor(dictionary=True)

    try:
        cursor.execute("""
            SELECT uniprot_id,
                   gene_name,
                   protein_name,
                   organism,
                   protein_function
            FROM cancer_proteins
            WHERE uniprot_id = %s
        """, (uniprot_id,))

        protein = cursor.fetchone()

    finally:
        cursor.close()
        connection.close()

    if protein is None:
        return jsonify({
            "error": "Protein not found"
        }), 404

    return jsonify(protein)


# Run Flask
if __name__ == "__main__":
    app.run(debug=False, port=5001)

