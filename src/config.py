import os
from dotenv import load_dotenv

load_dotenv()


def get_required_env(variable_name):
    value = os.getenv(variable_name)

    if not value:
        raise ValueError(
            f"Missing required environment variable: {variable_name}"
        )

    return value


# Source database: Supabase
SOURCE_DB_HOST = get_required_env("SOURCE_DB_HOST")
SOURCE_DB_PORT = get_required_env("SOURCE_DB_PORT")
SOURCE_DB_NAME = get_required_env("SOURCE_DB_NAME")
SOURCE_DB_USER = get_required_env("SOURCE_DB_USER")
SOURCE_DB_PASSWORD = get_required_env("SOURCE_DB_PASSWORD")


# Warehouse database: PostgreSQL
WAREHOUSE_DB_HOST = get_required_env("WAREHOUSE_DB_HOST")
WAREHOUSE_DB_PORT = get_required_env("WAREHOUSE_DB_PORT")
WAREHOUSE_DB_NAME = get_required_env("WAREHOUSE_DB_NAME")
WAREHOUSE_DB_USER = get_required_env("WAREHOUSE_DB_USER")
WAREHOUSE_DB_PASSWORD = get_required_env("WAREHOUSE_DB_PASSWORD")