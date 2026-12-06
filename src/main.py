from src.extract import extract_full
from src.load import load_full
from src.logger import get_logger

logger = get_logger()


def run_pipeline():
    tables = [
        "categories",
        "customers",
        "addresses",
        "products",
        "orders",
        "order_items",
        "payments",
    ]

    logger.info("Starting retail data pipeline")

    for table in tables:
        try:
            logger.info(f"Starting extraction: {table}")

            df = extract_full(table)

            logger.info(
                f"Extracted {len(df)} records from {table}"
            )

            logger.info(f"Starting load: {table}")

            records_loaded = load_full(
                df,
                table_name=table,
                schema="staging"
            )

            logger.info(
                f"Successfully loaded {records_loaded} records into {table}"
            )

        except Exception:
            logger.exception(
                f"Pipeline failed while processing {table}"
            )
            raise

    logger.info("Retail data pipeline completed successfully")


if __name__ == "__main__":
    run_pipeline()