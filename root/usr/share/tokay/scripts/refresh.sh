clear
set -eou pipefail
mkdir -p $HOME/.tokay
DATE=$(date +%Y%m%d)

clear
echo -e "\e[1;96m    - (Re-)Install apps from \e[1;92m/usr/share/tokay/flatpaks.txt"
echo -e "\e[1;96m    - Import the configuration files from \e[1;92m/usr/share/tokay/home/"
echo -e "\e[1;96m    - Make sure Tokay is on the latest version"
echo
echo -e "    \e[1;31mThis will overwrite some existing configuration files"
echo -e "\e[1;96m      Type \e[1;33m'tokay'\e[1;96m to start\e[0m"
echo
set -eou pipefail
read answer
if [[ $answer == "tokay" ]]; then
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  while IFS= read -r flatpak; do
  flatpak install \
    --noninteractive \
    flathub \
    "$flatpak"
  done < /usr/share/tokay/flatpaks.txt
        
  rsync \
    --recursive \
    --executability \
    --links \
    --mkpath \
    --perms \
    --times \
    --xattrs \
    /usr/share/tokay/home/ $HOME/
        
  hostnamectl set-hostname tokay
  dracut -f
  rpm-ostree initramfs --enable
  rpm-ostree update
  systemctl reboot
fi
else
    echo
    echo -e "  \e[1;91mOPERATION CANCELLED BY USER\e[0m"
    exit
fi
