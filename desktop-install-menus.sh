for file in usr/share/desktop-directories/Install.directory \
	usr/share/pixmaps/thunderbird.png \
	usr/share/applications/install-flatpak.desktop usr/share/pixmaps/flatpak.png \
	usr/share/applications/install-thunderbird.desktop \
	usr/share/applications/install-firefox.desktop usr/share/pixmaps/firefox.png
do
  dirname=$( dirname $file )
  basename=$( basename $file )
  cd /
  install -d $dirname
  wget -q https://opkg.linuxconsole.org/linuxconsole/2.12/$file
  mv $basename $dirname
done

for file in usr/bin/install-flatpak usr/bin/create-flatpak-loop-disk
do
  dirname=$( dirname $file )
  basename=$( basename $file )
  cd /
  install -d $dirname
  wget -q https://opkg.linuxconsole.org/linuxconsole/2.12/$file
  mv $basename $dirname
  chmod +x $dirname/$basename
done

if [ ! -e /root/local/.share/applications/opkg.desktop ] 
then
	install -d /root/Desktop
	install -d /root/.local/share/applications 
	wget -q https://opkg.linuxconsole.org/linuxconsole/2.12/usr/share/applications/opkg.desktop -O /root/.local/share/applications/opkg.desktop 
	cp /root/.local/share/applications/opkg.desktop /root/Desktop 
	cp /usr/share/applications/install-* /root/Desktop

	[ -e /media/MultiOS-EFI/ ] && [ -e /disk/MultiOS-USB/ ] && INSTALL_FLATPAK_LOOP=OK
	[ -e /ventoy/hook/debian/linuxconsole-hook.sh ] && [ -e /disk/MultiOS-USB/ ] && INSTALL_FLATPAK_LOOP=OK
        [ "$INSTALL_FLATPAK_LOOP" = "OK" ] && wget -q https://opkg.linuxconsole.org/linuxconsole/2.12/usr/share/applications/create-flatpak-loop-disk.desktop -O /root/.local/share/applications/create-flatpak-loop-disk.desktop
fi


cp /home/linuxconsole2026/x86_64/share/icons/hicolor/48x48/apps/carla*  /share/pixmaps

# WTF some app / icons not are not enable sometimes 
#sleep 2
#touch /root/Desktop/*.desktop
#touch /usr/share/applications/*.desktop
xdg-desktop-menu forceupdate
update-desktop-database

# [ -e /home/linuxconsole2026/x86_64/share/applications/org.gnome.Glade.desktop ] && rm /home/linuxconsole2026/x86_64/share/applications/org.gnome.Glade.desktop

echo
