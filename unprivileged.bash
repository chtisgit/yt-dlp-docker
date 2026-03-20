#!/bin/bash

source /venv/bin/activate
yt-dlp --remote-components ejs:github $*
files="$(ls -1)"
[ -z "$files" ] || cp -i ./* /data/

