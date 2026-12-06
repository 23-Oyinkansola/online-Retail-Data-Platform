import re
import pandas as pd
from sqlalchemy import text

from src.db import get_warehouse_engine


def validate_identifier(name):
    if not re.fullmatch(r"[a-zA-Z_][a-zA-Z0-9_]*", name):
        raise ValueError(f"Invalid SQL identifier: {name}")


def load_full(df, table_name, schema="staging"):
    validate_identifier(table_name)
    validate_identifier(schema)

    engine = get_warehouse_engine()

    with engine.begin() as connection:
        connection.execute(
            text(f'TRUNCATE TABLE "{schema}"."{table_name}"')
        )

        df.to_sql(
            name=table_name,
            con=connection,
            schema=schema,
            if_exists="append",
            index=False
        )

    return len(df)


def load_incremental(df, table_name, schema="staging"):
    validate_identifier(table_name)
    validate_identifier(schema)

    if df.empty:
        return 0

    engine = get_warehouse_engine()

    with engine.begin() as connection:
        df.to_sql(
            name=table_name,
            con=connection,
            schema=schema,
            if_exists="append",
            index=False
        )

    return len(df)


def load_in_batches(
    df,
    table_name,
    schema="staging",
    batch_size=10000
):
    validate_identifier(table_name)
    validate_identifier(schema)

    if batch_size <= 0:
        raise ValueError("batch_size must be greater than zero")

    if df.empty:
        return 0

    engine = get_warehouse_engine()

    with engine.begin() as connection:
        df.to_sql(
            name=table_name,
            con=connection,
            schema=schema,
            if_exists="append",
            index=False,
            chunksize=batch_size
        )

    return len(df)