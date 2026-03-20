#!/bin/bash

output_dir="/data"

if [ ! -d "$output_dir" ]; then
        echo "Mount a directory to $output_dir with the -v flag!"
        exit 1
fi

uid="$YTDLP_UID"
gid="$YTDLP_GID"

if [ -z "$uid" ]; then
        uid=$(stat -c '%u' "$output_dir")
fi
if [ -z "$gid" ]; then
        gid="$uid"
fi

tmp_dir=$(mktemp -d)
chown downloader:downloader "$tmp_dir"
cd "$tmp_dir" && su downloader -c "/unprivileged.bash $*"

