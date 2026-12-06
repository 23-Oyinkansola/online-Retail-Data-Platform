from src.extract import extract_full
from src.load import load_full

# Extract customers from Supabase
df = extract_full("customers")

print(f"Extracted: {len(df)} records")

# Load customers into warehouse
loaded = load_full(
    df,
    table_name="customers",
    schema="staging"
)

print(f"Successfully loaded: {loaded} records")


