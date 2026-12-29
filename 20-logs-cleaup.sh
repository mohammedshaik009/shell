#/bin/bash

SOURCE_DIR=$1
DAYS=${2:-14} #default to 14 days

if [ -z "$SOURCE_DIR" ]; then
    echo "ERROR:: Missing parameters"
    echo "USAGE:: $0 <source_dir> <days(optional)default todays}"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "source_dir $SOURCE_DIR does not exist"
    exit 1
fi

echo "scanning for $SOURCE_DIR log files older than 14 days"
FILES=$(find $SOURCE_DIR -type f -name "*.log" -mtime +$DAYS)

if [ -z "$FILES" ]; then
    echo "no log files found older than 14 days"
    exit 0
fi

while IFS= read -r FILE
do
    echo "files:$FILE"
        rm -rf $FILE
    echo "files deleted:$FILE"

done <<< "$FILES"