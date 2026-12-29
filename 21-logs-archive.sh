#!/bin/bash

SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14} #default to 14 days
TIMESTAMP=$(date "+%Y-%m-%d-%H-%M-%S")
if [ -z "$SOURCE_DIR" ] || [ -z "$DEST_DIR" ]; then
    echo "ERROR::Missing parameters Either source_dir or dest_dir"
    echo "USAGE:: $0 <source_dir> <dest_dir> <days(optional)default to 14>"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "source_dir $SOURCE_DIR does not exit"
    exit 1
fi

if [ ! -d "$DEST_DIR" ]; then
    echo "dest_dir $DEST_DIR does not exist"
    exit 1
fi

FILES=$(find "$SOURCE_DIR" -type f -name "*.log" -mtime +$DAYS)

if [ -z "$FILES" ]; then
    echo "no log files found older than 14 days"
    exit 0
fi

ARCHIVE_FILE=$DEST_DIR/logs_archive-$TIMESTAMP-tar.gz
tar -czvf "$ARCHIVE_FILE" $FILES

    if [ $? -eq 0 ]; then
            echo "ARCHIVAL is ...SUCCESS"
            while IFS= read -r FILE
            do
                echo "files: $FILE"
                    rm -rf $FILE
                echo "files deleted:$FILE"

            done <<< "$FILES"
    else
            echo "ARCHIVAL is ...FAILED"
    fi
    
