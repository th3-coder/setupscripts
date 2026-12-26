#!/bin/bash

updateDevice() {
   echo "Updating . . ."
   sudo apt update -y
   sudo apt upgrade -y
}

setupSSH () {
   sudo apt install openssh-server -y
   ssh-keygen -t ed25519

   echo "Public ssh key: "
   cat ~/.ssh/id_ed25519.pub
}

helperModules() {
   sudo apt install vim -y
   sudo apt install nmap -y
   sudo apt install freerdp3-shadow-x11 -y
   sudo apt install git -y
   sudo apt install python3 -y
   sudo apt install g++ -y
   sudo apt install gcc -y
   sudo apt install valgrind -y
}

setupProtonClient() {
   # create temp directory
   cd ~/ && mkdir proton_setup && cd proton_setup

   # download packages
   wget https://repo.protonvpn.com/debian/dists/stable/main/binary-all/protonvpn-stable-release_1.0.10_all.deb
   sudo dpkg -i ./protonvpn-stable-release_1.0.10_all.deb && sudo apt update
   sudo apt install proton-vpn-gnome-desktop
   sudo apt install gnome-shell-extension-appindicator gnome-shell-extension-prefs
   
   # authentication
   protonvpn signin haydocktanner@outlook.com
   protonvpn config set anonymous-crash-reports off
   protonvpn connect
   
   # cleanup and remove temp directory
   rm protonvpn-stable-release_1.0.10_all.deb
   cd .. && rm -r -f proton_setup
}

cleanDevice() {
   local reset=${1:-1}
   echo "Cleaning disk . . ."
   sudo apt autoremove
   echo "Restarting device . . ."
   if [ $reset -eq 1]; then
      sudo shutdown -r
   fi
}

main () {
   updateDevice
   setupSSH
   helperModules
   cleanDevice 0 # if set to 1, device will restart after installing packages
}

main

