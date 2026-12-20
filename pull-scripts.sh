#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/Wilson-Portugal/linux-system-scripts/main"
DEST_DIR="${HOME}/bin"
SCRIPTS=(
    "pull-scripts.sh"
    "schema_report.sh"
    "update.sh"
    "to-markdown.sh"
)

mkdir -p "$DEST_DIR"

for script in "${SCRIPTS[@]}"; do
    url="${REPO_RAW}/${script}"
    target="${DEST_DIR}/${script}"
    tmp_file="$(mktemp "${DEST_DIR}/.${script}.XXXXXX")"

    echo "Fetching ${script}..."
    curl -fsSL "$url" -o "$tmp_file"

    # Guard against accidentally writing an HTML error page if a path/branch changes
    if ! head -n 1 "$tmp_file" | grep -q '^#!/'; then
        echo "Error: ${script} does not start with a shebang; aborting replace." >&2
        rm -f "$tmp_file"
        exit 1
    fi

    chmod 0755 "$tmp_file"
    mv -f "$tmp_file" "$target"
    echo "Updated ${target}"
done

echo "Done."
