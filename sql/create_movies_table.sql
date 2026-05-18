
---

# `sql/create_movies_table.sql`

```sql
-- Create processed external table in Athena

CREATE EXTERNAL TABLE IF NOT EXISTS processed (
    movies STRING,
    year STRING,
    genre STRING,
    rating STRING,
    one_line STRING,
    stars STRING,
    votes STRING,
    runtime BIGINT,
    gross STRING
)
STORED AS PARQUET
LOCATION 's3://pranavi-aws-workshop-2026/processed/';