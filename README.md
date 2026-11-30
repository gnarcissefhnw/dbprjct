# Clinical Cancer Research Portal

## Project Overview

The Clinical Cancer Research Portal is a web-based application developed as part of the Databases course in 2026. It extends an existing clinical research database by providing an interactive interface for accessing, searching and visualizing cancer research information.

The application uses Flask to communicate with a MySQL database containing fictional clinical data and publicly available cancer research data.

## Objectives

- Provide a user-friendly interface for exploring cancer research data.
- Display dynamic database statistics.
- Allow users to search and browse cancer cases and cancer-related proteins.
- Visualize search results using interactive charts.
- Provide links to original external database entries.
- Enable programmatic data access through a RESTful API.

## Data Sources

The database integrates three sources of information:

- **Fictional clinical data:** 50 simulated patients and associated clinical records.
- **NCI Genomic Data Commons (GDC):** 20 publicly available cancer case records.
- **UniProt:** 5 cancer-related protein records associated with TP53, BRCA1, BRCA2, EGFR and KRAS.

External resources:

- GDC: https://portal.gdc.cancer.gov/
- UniProt: https://www.uniprot.org/

The fictional clinical records are not directly associated with the publicly available cancer cases or protein records.

## Database Overview

The MySQL database is named `clinical_research_etl_db`.

| Category | Number of entries |
|---|---:|
| Database tables | 15 |
| Patients | 50 |
| Clinical visits | 100 |
| Clinical staff | 8 |
| Diagnoses | 12 |
| Medications | 12 |
| Treatment protocols | 4 |
| GDC cancer cases | 20 |
| UniProt proteins | 5 |

## Application Features

### Home Page

- Project title and purpose
- Dynamic database statistics
- Search field
- Database browsing options

### Results Page

- Searchable cancer case and protein records
- Category filtering
- Dynamic result counts
- Interactive bar charts and pie charts
- External links to GDC and UniProt records

### Additional Pages

- About
- Help
- Contact
- RESTful API documentation

### RESTful API

The application provides read-only API endpoints that return JSON responses.

| Endpoint | Description |
|---|---|
| `/api/statistics` | Database statistics |
| `/api/cases` | All GDC cancer cases |
| `/api/cases?search=Breast` | Search cancer cases |
| `/api/proteins` | All UniProt proteins |
| `/api/proteins?gene=BRCA1` | Search by gene name |
| `/api/search?search=BRCA` | Search both research datasets |
| `/api/cases/<case_id>` | Individual cancer case |
| `/api/proteins/<uniprot_id>` | Individual protein |

Graphical search results can also be accessed directly through URLs, such as `/results?search=BRCA`.

## Technologies Used

- Python
- Flask
- MySQL
- MySQL Connector for Python
- HTML
- CSS
- JavaScript
- Chart.js
- Jinja2
- Visual Studio Code
- DBeaver
- Git and GitHub

## Installation and Setup

### 1. Install dependencies

```bash
python3 -m pip install -r requirements.txt
```

### 2. Import the database

Import the separately provided MySQL database dump into your local MySQL server.

The expected database name is `clinical_research_etl_db`.

### 3. Configure database access

Create a dedicated local read-only MySQL user using an administrator account:

```sql
CREATE USER IF NOT EXISTS 'clinical_web_user'@'localhost'
IDENTIFIED BY '';

GRANT SELECT ON clinical_research_etl_db.*
TO 'clinical_web_user'@'localhost';
```

The passwordless configuration is intended only for local academic demonstration. A password-protected account is recommended for other environments.

Database connection settings can be configured using the following environment variables:

- DB_HOST
- DB_PORT
- DB_USER
- DB_PASSWORD
- DB_NAME

An example configuration is provided in `.env.example`.

### 4. Run the application

```bash
python3 app.py
```

Open the application in a web browser:

http://127.0.0.1:5001

## Security and Privacy

The Flask application uses a dedicated read-only MySQL account.

Individual clinical patient records are not exposed through the website or RESTful API.

The clinical patient data is fictional. Public cancer research records are obtained from GDC and UniProt.

## Limitations

- The application contains a limited selection of publicly available research records.
- The charts describe the imported dataset and do not represent general cancer prevalence.
- External database links require an internet connection.
- The application is intended for local academic demonstration rather than production deployment.

## Author

Name: Gilianne Narcisse

Course: Databases

Year: 2026

## Disclaimer

This application was developed for educational purposes and is not intended for clinical diagnosis, treatment or medical decision-making.