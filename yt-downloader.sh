#!/bin/bash

if [ $# < 1 ]; then
    echo "usage: yt-downlader.sh <filename> [-p <project>]"
    exit 1
fi

filename="$1"
shift

while getopts "p:" opt; do
    case $opt in
        p) project="$OPTARG" ;;
        \?) echo "invalid option: -$OPTARG" >&2; exit 1;
    esac
done

echo "file: $filename"
echo "project: $project"

while read -r URL title; do
    yt-dlp -f bestvideo+bestaudio -S ext:mp4:m4a -S vcodec:avc1 $URL -o "$project-$title.%(ext)s"
done < $filename
