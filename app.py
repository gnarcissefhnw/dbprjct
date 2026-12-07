from flask import Flask, render_template, request
from config import Config
from db import fetch_all, fetch_one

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


if __name__ == "__main__":
    app.run(debug=True)
