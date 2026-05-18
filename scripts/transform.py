import sys
from awsglue.transforms import *
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
from pyspark.sql.functions import col

sc = SparkContext.getOrCreate()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)

# Read data from Glue Catalog
df = glueContext.create_dynamic_frame.from_catalog(
    database="workshop_db",
    table_name="raw"
).toDF()

# Show schema
df.printSchema()

# Clean data
df_clean = df.dropna()

# Preview cleaned data
df_clean.show(5)

# Write cleaned data to S3 processed folder as Parquet
df_clean.write.mode("overwrite").parquet(
    "s3://pranavi-aws-workshop-2026/processed/"
)

print("ETL Complete")
print("Original rows:", df.count())
print("Clean rows:", df_clean.count())

job.commit()