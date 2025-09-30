#!/bin/bash

# Import BSON files from initial-db/igamt-hl7 into MongoDB database inside Docker container
CONTAINER_NAME="hl7-igamt-db"
DB_NAME="hl7-igamt-db"
BSON_DIR="$(dirname "$0")/initial-db/igamt-hl7"

echo "Copying BSON files to container..."
docker cp "$BSON_DIR" "$CONTAINER_NAME":/tmp/igamt-hl7

echo "Running mongorestore inside $CONTAINER_NAME..."
docker exec "$CONTAINER_NAME" mongorestore --db "$DB_NAME" /tmp/igamt-hl7

echo "Cleaning up BSON files from container..."
docker exec "$CONTAINER_NAME" rm -rf /tmp/igamt-hl7

echo "Import completed."
