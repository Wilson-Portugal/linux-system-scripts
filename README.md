

# linux-system-scripts
Scripts that I maintain in my `$HOME/bin` folder.

## schema_report.sh

A bash script to print a limited schema report of tables and views from an **SQLite database** and save the output to a text file.

### Why it's useful
* Quickly documents database structure without dumping data
* Helpful for reference, debugging, or feeding schema context into notes/documentation

### Usage
```bash
# From the script's directory
./schema_report.sh <database.db>

# Explicit path to $HOME/bin
~/bin/schema_report.sh <database.db>

# If $HOME/bin is in your PATH
schema_report.sh <database.db>
```

## to-markdown.sh

A bash script to combine source and config files from a project into a single Markdown document with a table of contents and fenced code blocks.

### Why it's useful
- Bundles multi-file projects (including mixed languages like Fortran, PHP, SQL, JS, HTML, CSS, and shell scripts) into one readable snapshot
- Builds a clickable/listed table of contents and marks non-text files instead of dumping binary noise
- Uses `file -b --mime-type` plus an extension allowlist (`is_text_file()`) so source files aren't accidentally skipped

### Usage
```bash
# From the script's directory
./to-markdown.sh <file1> <file2> ... [output.md]

# Explicit path to $HOME/bin
~/bin/to-markdown.sh <file1> <file2> ... [output.md]

# If $HOME/bin is in your PATH
to-markdown.sh <file1> <file2> ... [output.md]
```

## update.sh

A bash script to perform a system update in a Debian based OS using the apt package manager.

This script also maintains a file `apt.list` in the `$HOME` folder giving you a quick update to all of your apt repository items.

### Usage
```bash
# From the script's directory
./update.sh

# Explicit path to $HOME/bin
~/bin/update.sh

# If $HOME/bin is in your PATH
update.sh
