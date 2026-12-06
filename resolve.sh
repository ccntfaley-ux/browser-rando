#for installing dependencies
apt install firefox-esr chromium epiphany-browser dillo netsurf-gtk snapd libfuse2 wget tar libgtk-3-0
wget https://apt.ladybird.org/pool/main/l/ladybird/ladybird_2026.49.1-1~ubuntu24.04_amd64.deb
sudo dpkg -i ladybird_2026.49.1-1~ubuntu24.04_amd64.deb
snap install mosaic
wget https://kristall.random-projects.net/download/Kristall-nightly-linux-x86_64.AppImage
wget https://download.servo.org/nightly/linux/servo-x86_64-linux-gnu.tar.gz
wget https://dl.basilisk-browser.org/basilisk-20261101202235.linux-x86_64-gtk3.tar.xz
tar -xvzf servo-x86_64-linux-gnu.tar.gz
tar -xf basilisk-20261101202235.linux-x86_64-gtk3.tar.xz
