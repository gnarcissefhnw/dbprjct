import csv
import io
import math
from flask import Flask, Response, jsonify, render_template, request
from config import Config
from db import fetch_all, fetch_one

app = Flask(__name__)
app.config["SECRET_KEY"] = Config.SECRET_KEY

PER_PAGE = 10


def get_database_stats():
    return {
        "patients": fetch_one("SELECT COUNT(*) AS cnt FROM patients")["cnt"],
        "protocols": fetch_one("SELECT COUNT(*) AS cnt FROM protocols")["cnt"],
        "gdc_cases": fetch_one("SELECT COUNT(*) AS cnt FROM gdc_cases")["cnt"],
        "cancer_proteins": fetch_one("SELECT COUNT(*) AS cnt FROM cancer_proteins")["cnt"],
        "visits": fetch_one("SELECT COUNT(*) AS cnt FROM visits")["cnt"],
    }


def run_search(query_text, search_type):
    like_pattern = f"%{query_text}%"

    if search_type == "proteins":
        sql = """
            SELECT
                uniprot_id,
                gene_name,
                protein_name,
                organism,
                protein_function,
                data_source
            FROM cancer_proteins
            WHERE %s = ''
               OR LOWER(uniprot_id) LIKE LOWER(%s)
               OR LOWER(gene_name) LIKE LOWER(%s)
               OR LOWER(protein_name) LIKE LOWER(%s)
               OR LOWER(organism) LIKE LOWER(%s)
               OR LOWER(protein_function) LIKE LOWER(%s)
               OR LOWER(data_source) LIKE LOWER(%s)
            ORDER BY gene_name ASC, uniprot_id ASC
        """
        params = (
            query_text,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
        )
        rows = fetch_all(sql, params)

        counts = {}
        for row in rows:
            label = row.get("gene_name") or row.get("data_source") or "Unspecified"
            counts[label] = counts.get(label, 0) + 1

        chart_data = {
            "title": "Matching Proteins by Gene / Source",
            "labels": list(counts.keys()),
            "values": list(counts.values()),
        }
        return rows, chart_data

    if search_type == "patients":
        sql = """
            SELECT
                p.mrn,
                p.sex,
                TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) AS age,
                ins_summary.insurance_provider,
                ins_summary.insurance_group_number,
                tc.primary_site,
                tc.tumor_type,
                tc.tumor_stage,
                pr_summary.protocols,
                v_summary.visit_count,
                v_summary.latest_visit_date,
                v_summary.latest_visit_type,
                v_summary.latest_lab_result
            FROM patients p
            LEFT JOIN tumor_characteristics tc ON p.mrn = tc.mrn
            LEFT JOIN (
                SELECT
                    ins.mrn,
                    SUBSTRING_INDEX(
                        GROUP_CONCAT(COALESCE(ins.insurance_provider, 'Unknown') ORDER BY ins.insurance_id ASC SEPARATOR ' || '),
                        ' || ',
                        1
                    ) AS insurance_provider,
                    SUBSTRING_INDEX(
                        GROUP_CONCAT(COALESCE(ins.insurance_group_number, '') ORDER BY ins.insurance_id ASC SEPARATOR ' || '),
                        ' || ',
                        1
                    ) AS insurance_group_number
                FROM insurance_details ins
                GROUP BY ins.mrn
            ) ins_summary ON p.mrn = ins_summary.mrn
            LEFT JOIN (
                SELECT
                    pp.mrn,
                    GROUP_CONCAT(
                        DISTINCT COALESCE(pr.study_protocol_name, pr.study_protocol_number, pr.ibis_protocol_number)
                        ORDER BY pr.protocol_id ASC SEPARATOR '; '
                    ) AS protocols
                FROM patient_protocols pp
                JOIN protocols pr ON pp.protocol_id = pr.protocol_id
                GROUP BY pp.mrn
            ) pr_summary ON p.mrn = pr_summary.mrn
            LEFT JOIN (
                SELECT
                    v.mrn,
                    COUNT(*) AS visit_count,
                    MAX(v.date_of_visit) AS latest_visit_date,
                    SUBSTRING_INDEX(
                        GROUP_CONCAT(COALESCE(v.type_of_visit, 'Visit') ORDER BY v.date_of_visit DESC, v.visit_id DESC SEPARATOR ' || '),
                        ' || ',
                        1
                    ) AS latest_visit_type,
                    SUBSTRING_INDEX(
                        GROUP_CONCAT(COALESCE(v.test_result_value, 'N/A') ORDER BY v.date_of_visit DESC, v.visit_id DESC SEPARATOR ' || '),
                        ' || ',
                        1
                    ) AS latest_lab_result
                FROM visits v
                GROUP BY v.mrn
            ) v_summary ON p.mrn = v_summary.mrn
            WHERE %s = ''
               OR CAST(p.mrn AS CHAR) LIKE %s
               OR LOWER(p.sex) LIKE LOWER(%s)
               OR LOWER(ins_summary.insurance_provider) LIKE LOWER(%s)
               OR LOWER(ins_summary.insurance_group_number) LIKE LOWER(%s)
               OR LOWER(tc.primary_site) LIKE LOWER(%s)
               OR LOWER(tc.tumor_type) LIKE LOWER(%s)
               OR LOWER(pr_summary.protocols) LIKE LOWER(%s)
               OR LOWER(v_summary.latest_visit_type) LIKE LOWER(%s)
               OR LOWER(v_summary.latest_lab_result) LIKE LOWER(%s)
            ORDER BY p.mrn ASC
        """
        params = (
            query_text,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
            like_pattern,
        )
        rows = fetch_all(sql, params)

        counts = {}
        for row in rows:
            label = row.get("insurance_provider") or row.get("sex") or "Unspecified"
            counts[label] = counts.get(label, 0) + 1

        chart_data = {
            "title": "De-Identified Patients by Insurance Provider",
            "labels": list(counts.keys()),
            "values": list(counts.values()),
        }
        return rows, chart_data

    # Default: category == "cases"
    sql = """
        SELECT
            g.gdc_case_id,
            g.project_id,
            g.primary_site,
            g.disease_type,
            g.mrn,
            p.sex,
            TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) AS age,
            ins_summary.insurance_provider,
            ins_summary.insurance_group_number,
            pr.study_protocol_number,
            pr.ibis_protocol_number,
            pr.study_protocol_name,
            v_summary.visit_count,
            v_summary.latest_visit_date,
            v_summary.latest_visit_type,
            v_summary.latest_lab_result
        FROM gdc_cases g
        LEFT JOIN patients p ON g.mrn = p.mrn
        LEFT JOIN patient_protocols pp ON p.mrn = pp.mrn
        LEFT JOIN protocols pr ON pp.protocol_id = pr.protocol_id
        LEFT JOIN (
            SELECT
                ins.mrn,
                SUBSTRING_INDEX(
                    GROUP_CONCAT(COALESCE(ins.insurance_provider, 'Unknown') ORDER BY ins.insurance_id ASC SEPARATOR ' || '),
                    ' || ',
                    1
                ) AS insurance_provider,
                SUBSTRING_INDEX(
                    GROUP_CONCAT(COALESCE(ins.insurance_group_number, '') ORDER BY ins.insurance_id ASC SEPARATOR ' || '),
                    ' || ',
                    1
                ) AS insurance_group_number
            FROM insurance_details ins
            GROUP BY ins.mrn
        ) ins_summary ON p.mrn = ins_summary.mrn
        LEFT JOIN (
            SELECT
                v.mrn,
                COUNT(*) AS visit_count,
                MAX(v.date_of_visit) AS latest_visit_date,
                SUBSTRING_INDEX(
                    GROUP_CONCAT(COALESCE(v.type_of_visit, 'Visit') ORDER BY v.date_of_visit DESC, v.visit_id DESC SEPARATOR ' || '),
                    ' || ',
                    1
                ) AS latest_visit_type,
                SUBSTRING_INDEX(
                    GROUP_CONCAT(COALESCE(v.test_result_value, 'N/A') ORDER BY v.date_of_visit DESC, v.visit_id DESC SEPARATOR ' || '),
                    ' || ',
                    1
                ) AS latest_lab_result
            FROM visits v
            GROUP BY v.mrn
        ) v_summary ON p.mrn = v_summary.mrn
        WHERE %s = ''
           OR LOWER(g.gdc_case_id) LIKE LOWER(%s)
           OR LOWER(g.project_id) LIKE LOWER(%s)
           OR LOWER(g.primary_site) LIKE LOWER(%s)
           OR LOWER(g.disease_type) LIKE LOWER(%s)
           OR CAST(g.mrn AS CHAR) LIKE %s
           OR LOWER(p.sex) LIKE LOWER(%s)
           OR LOWER(ins_summary.insurance_provider) LIKE LOWER(%s)
           OR LOWER(pr.study_protocol_number) LIKE LOWER(%s)
           OR LOWER(pr.ibis_protocol_number) LIKE LOWER(%s)
           OR LOWER(pr.study_protocol_name) LIKE LOWER(%s)
        ORDER BY g.primary_site ASC, g.gdc_case_id ASC
    """
    params = (
        query_text,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
        like_pattern,
    )
    rows = fetch_all(sql, params)

    counts = {}
    for row in rows:
        label = row.get("primary_site") or row.get("disease_type") or "Unspecified"
        counts[label] = counts.get(label, 0) + 1

    chart_data = {
        "title": "Matching GDC Cases by Primary Site",
        "labels": list(counts.keys()),
        "values": list(counts.values()),
    }
    return rows, chart_data


@app.route("/")
def index():
    stats = get_database_stats()
    return render_template("index.html", stats=stats)


@app.route("/results")
def results():
    query_text = request.args.get("q", "").strip()
    search_type = request.args.get("category", "cases").strip().lower()
    if search_type not in {"cases", "patients", "proteins"}:
        search_type = "cases"

    page = max(1, request.args.get("page", 1, type=int))
    rows, chart_data = run_search(query_text, search_type)

    total_results = len(rows)
    total_pages = max(1, math.ceil(total_results / PER_PAGE))
    page = min(page, total_pages)

    start_idx = (page - 1) * PER_PAGE
    end_idx = start_idx + PER_PAGE
    paginated_rows = rows[start_idx:end_idx]

    return render_template(
        "results.html",
        rows=paginated_rows,
        total_results=total_results,
        page=page,
        total_pages=total_pages,
        query_text=query_text,
        search_type=search_type,
        chart_data=chart_data,
    )


@app.route("/export/csv")
def export_csv():
    query_text = request.args.get("q", "").strip()
    search_type = request.args.get("category", "cases").strip().lower()
    if search_type not in {"cases", "patients", "proteins"}:
        search_type = "cases"

    rows, _ = run_search(query_text, search_type)

    output = io.StringIO()
    if search_type == "proteins":
        fieldnames = [
            "uniprot_id",
            "gene_name",
            "protein_name",
            "organism",
            "protein_function",
            "data_source",
        ]
    elif search_type == "patients":
        fieldnames = [
            "mrn",
            "sex",
            "age",
            "insurance_provider",
            "insurance_group_number",
            "primary_site",
            "tumor_type",
            "tumor_stage",
            "protocols",
            "visit_count",
            "latest_visit_date",
            "latest_visit_type",
            "latest_lab_result",
        ]
    else:
        fieldnames = [
            "gdc_case_id",
            "primary_site",
            "disease_type",
            "project_id",
            "mrn",
            "sex",
            "age",
            "insurance_provider",
            "study_protocol_number",
            "ibis_protocol_number",
            "study_protocol_name",
        ]

    writer = csv.DictWriter(output, fieldnames=fieldnames, extrasaction="ignore")
    writer.writeheader()
    writer.writerows(rows)

    filename = f"{search_type}_results.csv"
    return Response(
        output.getvalue(),
        mimetype="text/csv",
        headers={"Content-Disposition": f"attachment; filename={filename}"},
    )


@app.route("/about")
def about():
    return render_template("about.html")


@app.route("/help")
def help_page():
    return render_template("help.html")


@app.route("/contact")
def contact():
    return render_template("contact.html")


@app.route("/api/v1/results", methods=["GET"])
def api_results():
    query_text = request.args.get("q", "").strip()
    search_type = request.args.get("category", "cases").strip().lower()
    if search_type not in {"cases", "patients", "proteins"}:
        return jsonify({"error": "Invalid category. Use 'cases', 'patients', or 'proteins'."}), 400

    rows, chart_data = run_search(query_text, search_type)
    return (
        jsonify(
            {
                "query": query_text,
                "category": search_type,
                "count": len(rows),
                "chart": chart_data,
                "results": rows,
            }
        ),
        200,
    )


if __name__ == "__main__":
    app.run(debug=True, port=5001)
