from flask import Flask, render_template, request, jsonify
from config import Config
from db import fetch_all, fetch_one
import math

app = Flask(__name__)
app.config["SECRET_KEY"] = Config.SECRET_KEY


def get_database_stats():
    stats = {
        "patients": fetch_one("SELECT COUNT(*) AS cnt FROM patients")["cnt"],
        "protocols": fetch_one("SELECT COUNT(*) AS cnt FROM protocols")["cnt"],
        "cancer_proteins": fetch_one("SELECT COUNT(*) AS cnt FROM cancer_proteins")["cnt"],
        "gdc_cases": fetch_one("SELECT COUNT(*) AS cnt FROM gdc_cases")["cnt"],
        "visits": fetch_one("SELECT COUNT(*) AS cnt FROM visits")["cnt"],
    }
    return stats


@app.route("/")
def index():
    stats = get_database_stats()
    return render_template("index.html", stats=stats)


@app.route("/results")
def results():
    query_text = request.args.get("q", "").strip()
    search_type = request.args.get("category", "cases")
    return render_template(
        "results.html",
        query_text=query_text,
        search_type=search_type,
    )
page = max(1, request.args.get("page", 1, type=int))
per_page = 10
total_results = len(rows)
total_pages = max(1, math.ceil(total_results / per_page))
page = min(page, total_pages)

start_idx = (page - 1) * per_page
end_idx = start_idx + per_page
paginated_rows = rows[start_idx:end_idx]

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

    if search_type not in {"cases", "proteins"}:
        return jsonify({
            "error": "Invalid category. Use 'cases' or 'proteins'."
        }), 400

    rows, chart_data = run_search(query_text, search_type)

    return jsonify({
        "query": query_text,
        "category": search_type,
        "count": len(rows),
        "chart": chart_data,
        "results": rows,
    }), 200



if __name__ == "__main__":
    app.run(debug=True)
