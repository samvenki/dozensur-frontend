#!/bin/bash
# Copy the frontend checkout to the directory Nginx reads.
# Run as dpadmin after git pull. The checkout itself stays private.
set -euo pipefail

src=/home/dpadmin/dozensur-frontend
dest=/var/www/dozensur

rsync -a --delete --no-owner --no-group \
    --exclude '.git/' \
    --exclude 'nginx/' \
    "$src/" "$dest/"

find "$dest" -type d -exec chmod 2750 {} \;
find "$dest" -type f -exec chmod 640 {} \;
chgrp -R www-data "$dest"
