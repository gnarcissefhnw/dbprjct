# Clinical Cancer Research Portal

## Project Overview

The Clinical Cancer Research Portal is a web-based application developed as part of the Databases course in 2026. It extends an existing clinical research database by providing an interactive interface for accessing, searching, exporting, and visualizing cancer research information.

The application uses Flask to communicate with a MySQL database (`clinical_research_etl_db`) containing simulated clinical data and publicly available cancer research data.

## Objectives

- Provide a user-friendly interface for exploring clinical and public cancer research data.
- Display dynamic database statistics across core tables.
- Allow users to search, filter, paginate, and export de-identified patient records, GDC cancer cases, and UniProt proteins.
- Visualize search results using interactive Chart.js bar and doughnut charts.
- Provide links to original external database entries (GDC and UniProt).
- Enable programmatic data access through a read-only RESTful JSON API.

## Data Sources

The database integrates three sources of information:

- **Simulated clinical data:** 50 de-identified patients and associated clinical records (tumor characteristics, visits/labs, insurance details, and study protocols).
- **NCI Genomic Data Commons (GDC):** 20 publicly available cancer case records (11 linked to simulated patients by matching anatomical `primary_site`, and 9 preserved as unlinked GDC cases).
- **UniProt:** 5 cancer-related protein records associated with TP53, BRCA1, BRCA2, EGFR, and KRAS.

External resources:

- GDC: https://portal.gdc.cancer.gov/
- UniProt: https://www.uniprot.org/

## Database Overview

The MySQL database is named `clinical_research_etl_db`.

| Category | Number of entries |
|---|---:|
| Database tables | 15 |
| Patients | 50 |
| Tumor characteristics | 50 |
| Clinical visits | 100 |
| Clinical staff | 8 |
| Diagnoses | 12 |
| Medications | 12 |
| Treatment protocols | 4 |
| GDC cancer cases (11 linked by primary site, 9 unlinked) | 20 |
| UniProt proteins | 5 |

## Application Features

### Home Page

- Project title and purpose
- Dynamic database statistics
- Search field with category selector
- Direct database browsing links

### Results Page (`/results`)

- Searchable and paginated results (`10` records per page) across three categories:
  - **GDC Cancer Cases** (`category=cases`)
  - **De-Identified Patients & Visits** (`category=patients`)
  - **Cancer Proteins** (`category=proteins`)
- Dynamic result counts and filtered CSV export (`/export/csv`)
- Interactive Chart.js bar and doughnut chart toggle
- External links to original GDC and UniProt records

### Additional Pages

- About (`/about`)
- Help (`/help`)
- Contact (`/contact`)

### RESTful API & Export Endpoints

The application provides read-only endpoints returning JSON or CSV responses:

| Endpoint | Description |
|---|---|
| `/api/v1/results` | Default JSON results (`category=cases`) |
| `/api/v1/results?category=cases&q=Breast` | Search GDC cancer cases |
| `/api/v1/results?category=patients&q=Lung` | Search de-identified patients and visits |
| `/api/v1/results?category=proteins&q=BRCA1` | Search UniProt cancer proteins |
| `/export/csv?category=patients&q=` | Download filtered results as CSV |

Graphical search results can also be accessed directly through URLs such as `/results?category=proteins&q=BRCA`.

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
- Bootstrap 5
- DBeaver
- Git and GitHub


## Security and Privacy

- The Flask application connects using a dedicated read-only (SELECT-only) MySQL account.
- Direct personal identifiers (such as patient names and dates of birth) are excluded from web views, CSV exports, and RESTful API responses; only de-identified patient summaries (MRN, sex, calculated age, insurance provider/group, tumor primary site/stage, visit/lab summaries, and enrolled protocols) are displayed.
- All clinical patient records are simulated. Public cancer research records are obtained from GDC and UniProt.

## Limitations

- The application contains a limited selection of publicly available research records.
- The charts summarize the imported dataset and do not represent general clinical or epidemiological cancer prevalence.
- External database links require an active internet connection.
- The application is intended for local academic demonstration rather than production clinical deployment.

## Installation and Setup

### 1. Install dependencies

```bash
python3 -m pip install -r requirements.txt
