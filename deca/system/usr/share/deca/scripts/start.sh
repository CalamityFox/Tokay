clear
echo
echo -e "\e[1;96m      Thank you for installing deca!"
echo -e "\e[1;96m      A few things that need to be done:"
echo
echo -e "\e[1;96m    - Install the apps located at \e[1;33m/usr/share/deca/flatpaks.txt"
echo -e "\e[1;96m    - Import the configuration files from \e[1;33m/usr/share/deca/home/"
echo -e "\e[1;96m    - Make sure deca is on the latest version"
echo
echo -e "\e[1;96m      Type \e[1;33m'deca'\e[1;96m to start\e[0m"
echo
set -eou pipefail
read answer
if [[ $answer == "deca" ]]; then
    echo
    echo -e "    \e[1;35mThis may corrupt your home directory,"
    echo -e "    \e[1;35mso make sure you have a working backup!"
    echo
    echo -e "    \e[1;35mI am not responsible for you losing your data"
    echo -e "    \e[1;35mand your personal data will remain accessible in\e[0m \e[1;96mdeca\e[0m"

    echo -e "    \e[1;34mType\e[0m \e[1;35m'\e[0m\e[1;96mcontinue\e[0m\e[1;35m'\e[0m \e[1;34mto confirm you've understood\e[0m"
    echo
    read answer
    if [[ $answer == "continue" ]]; then
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        while IFS= read -r flatpak; do
         flatpak install -y --noninteractive flathub "$flatpak"
        done < /usr/share/deca/flatpaks.txt
       
        sudo flatpak override --filesystem=/usr/share/icons
        sudo flatpak override --filesystem=/usr/share/themes
        
        rm -r /usr/share/plymouth
        cp --force --recursive /usr/share/deca/home/* $HOME
        
        hostnamectl set-hostname deca
        dracut -f
        rpm-ostree update
        systemctl reboot
    else
    echo
    echo -e "  \e[1;91mOPERATION CANCELLED BY USER\e[0m"
    exit
fi
else
    echo
    echo -e "  \e[1;91mOPERATION CANCELLED BY USER\e[0m"
    exit
fi
