from src.logger import get_logger

logger = get_logger("test_pipeline")

logger.info("This is an info message")
logger.warning("This is a warning message")
logger.error("This is an error message")

print("Logger test completed.")