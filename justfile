process-images:
    #!/usr/bin/env bash
    set -euo pipefail

    find . -type f -name 'original-*.png' -print0 |
        while IFS= read -r -d '' input; do
            dir=$(dirname "$input")
            name=$(basename "$input")
            output="$dir/${name#original-}"

            echo "$input -> $output"
            magick "$input" -resize '1000x>' "$output"
            oxipng "$output"
        done
