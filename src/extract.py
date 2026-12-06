import pandas as pd
from sqlalchemy import text

from src.db import get_source_engine


def extract_full(table_name, schema="shop"):
    engine = get_source_engine()

    query = text(f'SELECT * FROM "{schema}"."{table_name}"')

    with engine.connect() as connection:
        df = pd.read_sql(query, connection)

    return df

def extract_incremental(
    table_name,
    last_extracted_at,
    schema="shop",
    timestamp_column="updated_at"
):
    engine = get_source_engine()

    query = text(
        f'SELECT * FROM "{schema}"."{table_name}" '
        f'WHERE "{timestamp_column}" > :last_extracted_at'
    )

    with engine.connect() as connection:
        df = pd.read_sql(
            query,
            connection,
            params={"last_extracted_at": last_extracted_at}
        )

    return df



def extract_in_chunks(
    table_name,
    chunk_size=10000,
    schema="shop"
):
    engine = get_source_engine()

    query = f'SELECT * FROM "{schema}"."{table_name}"'

    with engine.connect() as connection:
        for chunk in pd.read_sql(
            query,
            connection,
            chunksize=chunk_size
        ):
            yield chunk


if __name__ == "__main__":
    df = extract_full("customers")
    print(df.head())
    print(f"Total records: {len(df)}")
    print(f"Shape: {df.shape}")