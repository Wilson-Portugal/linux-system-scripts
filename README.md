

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
## update.sh

A bash script to perform a system update in a Debian based OS using the apt package manager.

This script also maintains a file `apt.list` in the `$HOME` folder giving you a quick update to all of your apt repository items.
