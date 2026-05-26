# AWS Data Pipeline Workshop

# End-to-End AWS ETL Pipeline Using Glue, PySpark, Athena & GitHub

---

# Project Overview

This project demonstrates the design and implementation of a cloud-native ETL (Extract, Transform, Load) pipeline using AWS services.

The pipeline processes a large raw movie dataset stored in Amazon S3, performs data cleaning and transformation using AWS Glue with PySpark, stores optimized Parquet files back into S3, and runs analytical SQL queries using Amazon Athena.

The entire workflow was version-controlled using Git and GitHub to simulate a real-world data engineering development lifecycle.

---

# Objectives

The primary goals of this project were:

- Build a scalable cloud-based ETL pipeline
- Learn AWS Glue and PySpark transformations
- Implement schema discovery using Glue Crawlers
- Store optimized analytical datasets using Parquet
- Perform SQL analytics using Athena
- Practice Git-based version control workflows
- Simulate production-style data engineering architecture

---

# Architecture

```text
Raw CSV Dataset (Amazon S3/raw)
                ↓
        AWS Glue Crawler
                ↓
        Glue Data Catalog
                ↓
      AWS Glue PySpark ETL
                ↓
 Optimized Parquet Files (S3/processed)
                ↓
         Amazon Athena
                ↓
       SQL Analytics Queries
```

---

# AWS Services Used

| Service | Purpose |
|---|---|
| Amazon S3 | Data lake storage |
| AWS Glue | ETL orchestration |
| Glue Crawler | Schema inference |
| Glue Data Catalog | Metadata management |
| PySpark | Distributed data transformation |
| Amazon Athena | SQL querying on S3 |
| Git/GitHub | Version control |

---

# Dataset Information

## Source Dataset

Downloaded the uncleaned dataset form Kaggle dataset for cleaning.

Movie and TV show metadata dataset containing:

- Movie titles
- Genres
- Ratings
- Votes
- Runtime
- Revenue/Gross
- Cast information
- One line description
- votes
- Runtime
- Gross

---

# Data Quality Summary

| Layer | Row Count |
|---|---:|
| Raw Dataset | 108,875 |
| Processed Dataset | 7,041 |

Large portions of the raw dataset contained:

- malformed values
- invalid numeric fields
- NULL-heavy rows
- broken schema formatting
- quotation inconsistencies

The ETL pipeline cleaned and standardized the dataset before analytics.

---

# S3 Data Lake Structure

```text
s3://pranavi-aws-workshop-2026/
│
├── raw/
│     └── movies.csv
│
├── processed/
│     └── parquet files
│
└── athena-results/
      └── query outputs
```

---

# Project Workflow

# Step 1 — Environment Setup

Configured:

- AWS account
- IAM role permissions
- AWS Glue Notebook
- GitHub repository
- VS Code integration

Created repository structure:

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
```

---

# Step 2 — Data Ingestion

Created an Amazon S3 bucket and uploaded the raw CSV dataset into:

```text
/raw/
```

Additional folders created:

```text
/processed/
/athena-results/
```

---

# Step 3 — Metadata Crawling

Configured AWS Glue Crawler to:

- scan raw CSV files
- infer schema automatically
- create Glue Data Catalog tables

Created:

- Glue database: `workshop_db`
- Metadata table for raw dataset

---

# Step 4 — PySpark ETL Development

Built transformation logic inside AWS Glue Notebook using PySpark.

---

# Transformations Performed

## NULL Handling

Removed rows with excessive missing values.

```python
df = df.dropna()
```

---

## Data Type Validation

Validated numeric fields such as:

- rating
- votes
- runtime

Used safe casting during analytics.

---

## Schema Cleaning

Removed malformed quotation marks and inconsistent formatting from:

- movie titles
- genres
- ratings

---

## Data Standardization

Standardized:

- string formatting
- schema consistency
- parquet export structure

---

# Step 5 — Parquet Optimization

Exported transformed data into:

```text
s3://pranavi-aws-workshop-2026/processed/
```

Using:

- Glue Parquet format
- Snappy compression
- columnar optimization

Benefits:

- faster query performance
- reduced storage size
- lower Athena scan costs

---

# Step 6 — SQL Analytics with Athena

Amazon Athena was used as the analytical warehouse layer.

Athena queried Parquet files directly from Amazon S3.

---

# Why Athena Instead of Redshift?

The original architecture planned to use Amazon Redshift Serverless.

However, AWS account subscription restrictions prevented Redshift activation.

Error encountered:

```text
The AWS Access Key Id needs a subscription for the service
```

To continue the workflow without blocking the project:

- Athena replaced Redshift
- Same SQL validation workflow was preserved
- Pipeline architecture remained analytics-ready

This reflects a real-world engineering adaptation scenario.

---

# Validation Queries

---

## Row Count Validation

```sql
SELECT COUNT(*) AS total_rows
FROM processed;
```

### Result

| Dataset | Rows |
|---|---:|
| Raw | 108,875 |
| Processed | 7,041 |

---

## Average Rating Validation

```sql
SELECT AVG(TRY_CAST(rating AS DOUBLE)) AS avg_rating
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL;
```

### Result

| Dataset | Avg Rating |
|---|---:|
| Raw Dataset | 41.079 |
| Processed Dataset | 6.861 |

The raw dataset produced unrealistic values because malformed strings were incorrectly interpreted as numbers.

The cleaned dataset produced realistic analytical output.

---

## Genre Distribution Query

```sql
SELECT genre, COUNT(*) AS total
FROM processed
WHERE genre IS NOT NULL
AND genre <> ''
GROUP BY genre
ORDER BY total DESC
LIMIT 10;
```

### Top Genres

- Comedy
- Animation, Action, Adventure
- Drama
- Documentary
- Crime, Drama, Mystery

---

## Highest Rated Movies Query

```sql
SELECT movies,
       TRY_CAST(rating AS DOUBLE) AS rating_value
FROM processed
WHERE TRY_CAST(rating AS DOUBLE) IS NOT NULL
ORDER BY rating_value DESC
LIMIT 10;
```

### Sample Results

| Movie | Rating |
|---|---:|
| BoJack Horseman | 9.9 |
| Avatar: The Last Airbender | 9.9 |
| Dexter | 9.8 |
| Dark | 9.7 |

---

# Challenges Faced

## 1. AWS IAM Permission Issues

Initially encountered:

- notebook creation failures
- policy permission errors
- role access issues

Resolved by:

- creating custom IAM role policies
- attaching Glue and S3 permissions

---

## 2. Glue Notebook Recovery Issues

The Glue notebook session was accidentally lost because the notebook was not saved properly.

Recovery process:

- extracted code from script editor
- rebuilt transformation scripts locally in VS Code
- committed versions into GitHub

---

## 3. Redshift Subscription Restriction

Redshift Serverless could not be activated despite free-tier enrollment.

Error:

```text
The AWS Access Key Id needs a subscription for the service
```

Solution:

- replaced Redshift with Athena
- preserved warehouse validation workflow

---

## 4. Athena Type Casting Errors

Encountered errors:

```text
INVALID_CAST_ARGUMENT
Cannot cast '' to DOUBLE
```

Cause:

- malformed quotation values
- corrupted numeric fields

Solution:

Used:

```sql
TRY_CAST()
```

instead of:

```sql
CAST()
```

---

## 5. Git & VS Code Workflow Issues

Faced:

- duplicate local repo confusion
- commit editor lock screen
- missing README structure

Resolved by:

- cleaning repository structure
- staging files properly
- learning Git commit workflow

---

# Key Learnings

This project provided hands-on experience with:

- Cloud ETL architecture
- Data lake design
- PySpark transformations
- AWS Glue Crawlers
- Athena SQL analytics
- Git version control
- Data quality validation
- Handling real-world malformed datasets
- Debugging cloud infrastructure issues

---

# Final Repository Structure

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
```

---

# Final Cleanup & Cost Control

To ensure zero unnecessary AWS costs, the following cleanup steps were performed:

- Stopped Glue notebook sessions
- Deleted unused temporary resources
- Verified S3 storage usage
- Removed temporary query outputs
- Monitored AWS billing dashboard

---

# Author

Pranavi Narukula.

AWS Data Engineering Workshop Project
