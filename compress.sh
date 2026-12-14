#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# Calculate and save the MD5 hash
echo "Calculating MD5 hash..."
md5sum "$FILE" > "$HASH"

# Compress the file using the selected format
if [[ "$COMPRESSION" == GZIP ]]; then
echo "Compressing file using GZIP..."
gzip -c "$FILE" > "$FILE.gz"

elif [[ "$COMPRESSION" == XZ ]]; then
echo "Compressing file using XZ..."
xz -c "$FILE" > "$FILE.xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
echo "Compressing file using BZIP2..."
bzip2 -c "$FILE" > "$FILE.bz2"

elif [[ "$COMPRESSION" == ZIP ]]; then
echo "Compressing file using ZIP..."
zip -j "$ZIP" "$FILE"

elif [[ "$COMPRESSION" == TAR ]]; then
echo "Compressing file using TAR..."
tar -cf "$ARCHIVE" "$FILE"

else
echo "ERROR: invalid compression format: $COMPRESSION"
exit 1
fi

echo "Compression completed successfully!"
echo "MD5 hash saved in $HASH"
