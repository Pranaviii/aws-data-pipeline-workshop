# AWS Data Pipeline Workshop

## Overview

Built an end-to-end AWS ETL and analytics pipeline using AWS cloud services, PySpark, and Git-based version control. The project ingests raw movie data into Amazon S3, processes and cleans the dataset using AWS Glue and PySpark, stores optimized Parquet outputs, and performs analytical querying using AWS query services.

---

# Architecture

Raw CSV Dataset (S3/raw)
        ↓
AWS Glue Crawler
        ↓
Glue Data Catalog
        ↓
AWS Glue PySpark ETL
        ↓
Cleaned Parquet Data (S3/processed)
        ↓
Athena / Redshift Query Layer
        ↓
SQL Analytics & Validation

---

# Technologies Used

- Amazon S3
- AWS Glue
- AWS Glue Data Catalog
- PySpark
- SQL
- Amazon Athena
- Amazon Redshift Serverless (Planned Warehouse Layer)
- Git & GitHub
- VS Code

---

# Dataset Summary

| Metric | Value |
|---|---|
| Original Rows | 9,999 |
| Clean Rows | 7,041 |
| Removed Rows | 2,958 |

---

# Project Workflow

## Step 1 — Data Ingestion

- Created AWS S3 bucket
- Uploaded raw movie dataset into:
  - `s3://<bucket-name>/raw/`

---

## Step 2 — Metadata Crawling

- Configured AWS Glue Crawler
- Scanned raw dataset
- Automatically generated schema metadata
- Created Glue Data Catalog table

---

## Step 3 — ETL Transformation

Performed PySpark transformations using AWS Glue:

- NULL value handling
- Schema validation
- Data type formatting
- Runtime conversion
- Data cleaning
- Invalid record removal

---

## Step 4 — Parquet Export

- Exported transformed dataset into optimized Parquet format
- Stored cleaned data in:
  - `s3://<bucket-name>/processed/`

---

## Step 5 — Query & Analytics Layer

### Athena Validation

Configured Amazon Athena for serverless SQL querying:

- Created Athena query result location:
  - `s3://<bucket-name>/athena-results/`

Executed SQL validation queries for:

- Row counts
- Average ratings
- Runtime analysis
- Genre exploration
- Sample data validation

### Redshift Serverless (Planned)

Originally intended to load Parquet files into Amazon Redshift Serverless using COPY commands for warehousing and analytics workloads.

---

## Step 6 — Version Control

- Maintained project using Git and GitHub
- Stored ETL scripts and SQL files in structured repository
- Used VS Code for development and source control

---

# Repository Structure

```text
aws-data-pipeline-workshop/
│
├── scripts/
│   └── transform.py
│
├── sql/
│   ├── create_movies_table.sql
│   └── validation_queries.sql
│
└── README.md