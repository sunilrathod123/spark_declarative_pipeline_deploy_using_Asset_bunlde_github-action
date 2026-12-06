
from pyspark import pipelines as dp


@dp.table(
    name="employees",
    comment="Employee data loaded dynamically based on environment"
)
def employees():

    # Get environment configuration
    env = spark.conf.get("env")

    # Get source schema
    source_schema = spark.conf.get("source_schema")

    # Construct source table dynamically
    source_table = f"{env}.{source_schema}.employees"

    print(f"Environment: {env}")
    print(f"Source table: {source_table}")

    # Read source
    df = spark.read.table(source_table)

    return df
