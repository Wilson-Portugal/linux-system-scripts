#!/bin/bash

# Script: to_markdown.sh
# Usage: ./to_markdown.sh file1 file2 file3 ... [output.md]

if [ $# -lt 1 ]; then
    echo "Usage: $0 <file1> <file2> <file3> ... [output.md]"
    echo "Example: $0 main.py utils.py config.py handler.py combined.md"
    echo "Example: $0 main.py utils.py config.py handler.py (uses timestamped default)"
    exit 1
fi

# Helper function to check if a file should be treated as text/code
is_text_file() {
    local mime_type="$1"
    local ext="$2"

    case "$mime_type" in
        text/*|application/javascript|application/x-javascript|application/json|inode/x-empty)
            return 0
            ;;
    esac

    case "$ext" in
        f90|f95|f03|f08|js|mjs|cjs|ts|css|html|htm|php|py|pl|PL|sh|bash|sql|json|xml|md|txt)
            return 0
            ;;
    esac

    return 1
}

# Helper function to print section headers cleanly
write_section_header() {
    local fname="$1"
    local folder="$2"
    local outfile="$3"

    echo "## $fname" >> "$outfile"
    if [ "$folder" != "." ]; then
        echo "### $folder" >> "$outfile"
    fi
}

# Get the last argument
last_arg="${!#}"

# Check if last argument is a .md file
if [[ "$last_arg" == *.md ]]; then
    output_file="$last_arg"
    # Remove last argument from processing
    set -- "${@:1:$#-1}"
else
    # Generate timestamp for default output file
    timestamp=$(date +"%Y%m%d_%H%M%S")
    output_file="combined_${timestamp}.md"
fi

# Create markdown file with header
echo "# Combined Code Files" > "$output_file"
echo "" >> "$output_file"
echo "* **Generated on        :** $(date)" >> "$output_file"
echo "* **Running on system   :** $(hostname -f)" >> "$output_file"
echo "* **Running as user     :** $(whoami)" >> "$output_file"
echo "* **Running from folder :** $(pwd)" >> "$output_file"
echo "" >> "$output_file"

# Add Table of Contents
echo "## Table of Contents" >> "$output_file"
for file in "$@"; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        ext="${file##*.}"
        mime_type=$(file -b --mime-type "$file")
        if is_text_file "$mime_type" "$ext"; then
            echo "* [$filename](#$filename)" >> "$output_file"
        else
            echo "* [$filename](#$filename) *(non-text file)*" >> "$output_file"
        fi
    fi
done
echo "" >> "$output_file"

# Process each input file
for file in "$@"; do
    # Check if file exists
    if [ ! -f "$file" ]; then
        echo "Warning: File '$file' not found, skipping..." >&2
        continue
    fi

    # Extract filename, folder, extension, and MIME type
    filename=$(basename "$file")
    foldername=$(dirname "$file")
    ext="${file##*.}"
    mime_type=$(file -b --mime-type "$file")

    # Skip binary/non-text files
    if ! is_text_file "$mime_type" "$ext"; then
        echo "Skipping non-text file: $file ($mime_type)" >&2
        write_section_header "$filename" "$foldername" "$output_file"
        echo "" >> "$output_file"
        echo "> *Note: Skipped non-text/binary file ($mime_type)*" >> "$output_file"
        echo "" >> "$output_file"
        continue
    fi

    # Determine code block language based on file extension
    case "$ext" in
        css) lang="css" ;;
        html|htm) lang="html" ;;
        php) lang="php" ;;
        py) lang="python" ;;
        pl|PL) lang="perl" ;;
        js|mjs|cjs) lang="javascript" ;;
        ts) lang="typescript" ;;
        json) lang="json" ;;
        sql) lang="sql" ;;
        java) lang="java" ;;
        cpp|cc|cxx) lang="cpp" ;;
        c|h) lang="c" ;;
        rb) lang="ruby" ;;
        go) lang="go" ;;
        rs) lang="rust" ;;
        f90|f95|f03|f08) lang="fortran" ;;
        sh|bash) lang="bash" ;;
        *) lang="plaintext" ;;
    esac

    # Add section header via helper function
    write_section_header "$filename" "$foldername" "$output_file"
    echo "" >> "$output_file"
    echo "\`\`\`$lang" >> "$output_file"
    nl -ba -w4 -s": " "$file" >> "$output_file"
    echo "\`\`\`" >> "$output_file"
    echo "" >> "$output_file"
done

echo "✓ Markdown file created: $output_file"
echo ""

