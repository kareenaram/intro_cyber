#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    echo "Extracting file using GZIP..."
    gzip -d "$ARCHIVE"

elif [[ "$ARCHIVE" == *.xz ]]; then
    echo "Extracting file using xz..."
    xz -d "$ARCHIVE"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    echo "Extracting file using BZIP2..."
    bzip2 -d "$ARCHIVE"

elif [[ "$ARCHIVE" == *.zip ]]; then
    echo "Extracting file using Zip..."
    unzip -o "$ARCHIVE"

elif [[ "$ARCHIVE" == *.tar ]]; then
    echo "Extracting file using TAR..."
    tar -xf "$ARCHIVE"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

echo "Checking MD% hash..."
md5sum -c "$Hash"