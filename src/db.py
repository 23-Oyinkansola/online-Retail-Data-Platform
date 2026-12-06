from sqlalchemy import URL, create_engine
from sqlalchemy.exc import OperationalError
from time import sleep

from src.config import (
    SOURCE_DB_HOST,
    SOURCE_DB_PORT,
    SOURCE_DB_NAME,
    SOURCE_DB_USER,
    SOURCE_DB_PASSWORD,
    WAREHOUSE_DB_HOST,
    WAREHOUSE_DB_PORT,
    WAREHOUSE_DB_NAME,
    WAREHOUSE_DB_USER,
    WAREHOUSE_DB_PASSWORD,
)


def create_database_engine(host, port, database, user, password):
    connection_url = URL.create(
        drivername="postgresql+psycopg2",
        username=user,
        password=password,
        host=host,
        port=int(port),
        database=database,
    )

    return create_engine(
        connection_url,
        pool_pre_ping=True,
        pool_recycle=1800,
    )


def connect_with_retry(engine, attempts=3, wait_seconds=5):
    for attempt in range(1, attempts + 1):
        try:
            with engine.connect() as connection:
                connection.exec_driver_sql("SELECT 1")

            return True

        except OperationalError:
            if attempt == attempts:
                raise

            sleep(wait_seconds)


def get_source_engine():
    engine = create_database_engine(
        SOURCE_DB_HOST,
        SOURCE_DB_PORT,
        SOURCE_DB_NAME,
        SOURCE_DB_USER,
        SOURCE_DB_PASSWORD,
    )

    connect_with_retry(engine)
    return engine


def get_warehouse_engine():
    engine = create_database_engine(
        WAREHOUSE_DB_HOST,
        WAREHOUSE_DB_PORT,
        WAREHOUSE_DB_NAME,
        WAREHOUSE_DB_USER,
        WAREHOUSE_DB_PASSWORD,
    )

    connect_with_retry(engine)
    return engine