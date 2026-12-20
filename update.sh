#!/bin/bash

set -e

echo "updating repositories";
echo "---------------------";
sudo apt update;
echo;

# echo "upgrading software";
# echo "------------------";
#sudo apt upgrade -y;
# echo;

# echo "upgrading distributions";
# echo "-----------------------";
#sudo apt dist-upgrade -y;
# echo;

echo "upgrading system";
echo "-----------------------";
sudo apt full-upgrade -y;
echo;

echo "removing unneccessary items";
echo "---------------------------";
sudo apt --purge autoremove -y;
echo;

echo "cleaning system";
echo "---------------";
sudo apt clean all;
echo;

echo "updating apt.list";
echo "-----------------";
apt list > ~/apt.list 2>/dev/null;
echo;
