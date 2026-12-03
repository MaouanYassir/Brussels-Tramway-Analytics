# Brussels Tramway Analytics

## Project Overview

An end-to-end Business Intelligence project designed to monitor the operational performance of a simulated Brussels tramway network. The project transforms raw transport data into actionable KPIs and interactive Power BI dashboards.

The analysis focuses on trip performance, punctuality and operational incidents.

> Disclaimer: This is an independent portfolio project based on synthetic data generated with Mockaroo. It is not an official STIB/MIVB report and does not represent actual network performance.

## Business Objectives

- Monitor trip completion, cancellations and interruptions.
- Evaluate punctuality and arrival deviations across tram lines.
- Identify incident frequency, types and duration.
- Compare operational performance across periods and lines.
- Provide an interactive reporting solution for operational decision-making.

## Technologies

| Technology | Purpose |
|---|---|
| Mockaroo | Synthetic data generation |
| SQL Server | Data storage, cleaning and transformation |
| T-SQL | Data quality checks, analytical queries and dimensional modeling |
| Power BI Desktop | Semantic modeling and interactive reporting |
| DAX | KPIs and time intelligence |
| PBIP / PBIR | Versionable Power BI project structure |
| OpenAI Codex | AI-assisted report layout and visual design |

## Data Architecture

The project follows a three-layer architecture implemented in SQL Server:

```mermaid
flowchart LR
    A[CSV files] --> B[Bronze: Raw tables]
    B --> C[Silver: Cleaned views]
    C --> D[Gold: Dimensional views]
    D --> E[Power BI semantic model]
    E --> F[Interactive dashboards]
```

- **Bronze:** raw source tables.
- **Silver:** data cleaning, type conversion and standardization through SQL views.
- **Gold:** analytical fact and dimension views, joins and business calculations, including arrival deviation in minutes.

## Data Model

The dimensional model supports analysis of trips, stop events and incidents across shared business dimensions. The Power BI semantic model contains relationships and DAX measures used throughout the report.

![Data model](Images/data_model.png)

## Power BI Dashboards

### 1. Trip Performance

Monitors trip volumes, completion rates, cancellations, interruptions and monthly performance changes.

![Trip Performance](Images/trip_performance.png)

### 2. Punctuality Analysis

Evaluates on-time and delayed stop passages, average delays and punctuality across tram lines.

![Punctuality Analysis](Images/punctuality_analysis.png)

### 3. Incident Analysis

Monitors total incidents, average daily incidents, the proportion of trips affected by incidents, average incident duration and month-over-month incident growth. Visuals compare incident types, tram lines and monthly trends.

![Incident Analysis](Images/incident_analysis.png)

## Repository Structure

```text
Brussels-Tramway-Analytics/
├── data/                 # Synthetic source datasets
├── Images/               # Dashboard and data model screenshots
├── POWER BI/             # PBIX report and PBIP project files
├── SQL/                  # Database, Bronze, Silver and Gold scripts
└── README.md
```

## Getting Started

1. Run the database creation and Bronze table scripts in SQL Server.
2. Import the corresponding CSV datasets into the Bronze tables.
3. Run the Silver and Gold view scripts in order.
4. Open the PBIX report in Power BI Desktop to explore the dashboards.
5. To refresh the report against your own database, update the SQL Server connection settings and refresh the semantic model.

The PBIP project is also provided for source-level inspection and further report development. The SQL scripts define the database structure and views; importing the source data is a separate step.

## Skills Demonstrated

SQL data transformation, dimensional modeling, data quality, DAX, time intelligence, operational KPI design, interactive reporting and AI-assisted report authoring.

## Author

Yassir Maouan — Business Data Analyst

This project combines Business Intelligence skills with practical experience in public transport operations.
