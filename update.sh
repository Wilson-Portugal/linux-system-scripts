#!/bin/bash

set -e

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
