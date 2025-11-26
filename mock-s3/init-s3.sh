#!/bin/sh
set -e

echo "[init-s3] Uploading files to S3 mock..."

# S3 endpoint
S3_ENDPOINT=http://s3-mock:9090

# Bucket name
BUCKET_SITE=test-site
BUCKET_MAINTENANCE=test-maintenance

# Upload index.html
aws --endpoint-url=$S3_ENDPOINT s3 cp /data/test-site/index.html s3://$BUCKET_SITE/index.html
aws --endpoint-url=$S3_ENDPOINT s3 cp /data/test-maintenance/index.html s3://$BUCKET_MAINTENANCE/index.html

echo "[init-s3] Upload completed."