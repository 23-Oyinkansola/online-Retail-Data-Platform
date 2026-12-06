# from dotenv import load_dotenv
# import os
# from sqlalchemy import create_engine, text
# from sqlalchemy.engine import URL

# load_dotenv()

# source_host = os.getenv("SOURCE_DB_HOST")
# source_port = os.getenv("SOURCE_DB_PORT")
# source_name = os.getenv("SOURCE_DB_NAME")
# source_user = os.getenv("SOURCE_DB_USER")
# source_password = os.getenv("SOURCE_DB_PASSWORD")

# connection_url = URL.create(
#     drivername="postgresql+psycopg2",
#     username=source_user,
#     password=source_password,
#     host=source_host,
#     port=int(source_port),
#     database=source_name,
#     query={"sslmode": "require"}
# )

# engine = create_engine(connection_url)

# with engine.connect() as connection:
#     print("Database connection is active!")
#     result = connection.execute(
#         text("SELECT current_database(), current_user")
#     )

#     result = connection.execute(text("""
#         SELECT table_name
#         FROM information_schema.tables
#         WHERE table_schema = 'shop'
#         ORDER BY table_name;
#     """))

# for row in result:
#     print(row[0])

#     print("Connection successful!")
#     print(result.fetchone())