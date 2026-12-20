#!/bin/bash

set -e

require_apt_os() {
    local os_release="/etc/os-release"
    local id="" id_like="" pretty_name=""

    if [[ ! -r "$os_release" ]]; then
        echo "Cannot read $os_release; aborting before sudo." >&2
        return 1
    fi

    # Parse safely without sourcing arbitrary code into the current shell
    id=$(sed -n 's/^ID=//p' "$os_release" | head -n1 | tr -d '"')
    id_like=$(sed -n 's/^ID_LIKE=//p' "$os_release" | head -n1 | tr -d '"')
    pretty_name=$(sed -n 's/^PRETTY_NAME=//p' "$os_release" | head -n1 | tr -d '"')

    if ! command -v apt >/dev/null 2>&1; then
        echo "apt not found on ${pretty_name:-this system}; aborting before sudo." >&2
        return 1
    fi

    case " ${id,,} ${id_like,,} " in
        *" debian "*|*" ubuntu "*|*" raspbian "*)
            echo "Detected OS: ${pretty_name:-$id}"
            echo
            return 0
            ;;
        *)
            echo "Unsupported OS (ID=${id:-unknown}, ID_LIKE=${id_like:-none}); aborting before sudo." >&2
            return 1
            ;;
    esac
}

update_repositories() {
    echo "updating repositories";
    echo "---------------------";
    sudo apt update;
    echo;
}

is_upgradeable() {
    local upgradable
    upgradable=$(apt list --upgradable 2>/dev/null | grep -v '^Listing\.\.\.' || true)
    if [[ -z "$upgradable" ]]; then
        echo "All packages are up to date; skipping full-upgrade."
        return 0
    else
        return 1
    fi
}

require_apt_os
upgrade_software() {
    echo "upgrading software";
    echo "------------------";
    sudo apt upgrade -y;
    echo;
}

upgade_distribution() {
    echo "upgrading distributions";
    echo "-----------------------";
    sudo apt dist-upgrade -y;
    echo;
}

upgrade_system() {
    echo "upgrading system";
    echo "-----------------------";
    sudo apt full-upgrade -y;
    echo;
}

removing_items() {
    echo "removing unneccessary items";
    echo "---------------------------";
    sudo apt --purge autoremove -y;
    echo;
}

cleaning_system() {
    echo "cleaning system";
    echo "---------------";
    sudo apt clean all;
    echo;
}

updating_apt_list() {
    echo "updating apt.list";
    echo "-----------------";
    apt list > ~/apt.list 2>/dev/null;
    echo;
}

update_repositories
if [ "is_upgradeable" == "1" ]; then
    upgrade_software
    # upgade_distribution # do not enable unless required
    # upgrade_system # do not enable unless required
    removing_items
    cleaning_system
fi;
updating_apt_list

echo "System update completed with no errors."
