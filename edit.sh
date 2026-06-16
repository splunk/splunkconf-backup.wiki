#!/bin/bash


# Define the banner
BANNER="> **Note**: 📢 **This Wiki has moved!** The documentation for \`splunkconf-backup\` is now hosted at: **[https://splunk.github.io/splunkconf-backup/](https://splunk.github.io/splunkconf-backup/)**. This wiki page is no longer being updated.\n\n---\n\n"

# Loop through all markdown files
for file in *.md; do
  # Create a temp file with the banner + original content
  echo -e "$BANNER" > "${file}.tmp"
  cat "$file" >> "${file}.tmp"
  mv "${file}.tmp" "$file"
  echo "Updated $file"
done

