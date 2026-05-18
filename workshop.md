### AWS Data Pipeline Workshop

## Overview

Built an end-to-end AWS ETL pipeline using:

Amazon S3
AWS Glue
PySpark
AWS Redshift Serverless
GitHub Version Control

## Architecture

Raw CSV (S3/raw)
        ↓
AWS Glue Crawler
        ↓
Glue Data Catalog
        ↓
AWS Glue PySpark ETL
        ↓
Cleaned Parquet Data (S3/processed)
        ↓
Amazon Redshift Serverless
        ↓
SQL Analytics Queries

## Technologies Used

    AWS S3
    AWS Glue(Original rows: 9999, Clean rows: 7041)
    PySpark
    AWS Glue Data Catalog
    AWS Redshift Serverless
    Git/GitHub
    SQL

## Project Workflow
    Step 1 — Data Ingestion
    Created S3 bucket
    Uploaded raw movie dataset
    Step 2 — Metadata Crawling
    Configured Glue Crawler
    Created Glue Data Catalog table
    Step 3 — ETL Transformation Performed:
        NULL handling
        Type formatting
        Schema validation
        Data cleaning
    Step 4 — Parquet Export
    Exported optimized parquet files to S3 processed layer
    Step 5 — Redshift Warehousing
    Created warehouse table
    Loaded parquet data using COPY command
    Step 6 — Validation

    Executed aggregate SQL queries for:
        row counts
        averages
        sampling

## Repository Structure
scripts/
    transform.py

sql/
    create_movies_table.sql
    validation_queries.sql