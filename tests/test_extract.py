from src.extract import extract_incremental, extract_in_chunks

# Test incremental extraction
print("\n--- Incremental Extraction ---")

df = extract_incremental(
    table_name="customers",
    last_extracted_at="2026-01-01"
)

print(f"Incremental records: {len(df)}")
print(df.head())


# Test chunked extraction
print("\n--- Chunked Extraction ---")

total_records = 0

for chunk in extract_in_chunks(
    table_name="customers",
    chunk_size=50
):
    total_records += len(chunk)
    print(f"Retrieved batch: {len(chunk)} records")

print(f"Total records retrieved: {total_records}")