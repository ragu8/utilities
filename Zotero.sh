#!/bin/bash
set -e

ZVERSION="7.0.22"
ZFILE="Zotero-${ZVERSION}_linux-x86_64.tar.bz2"
ZURL="https://download.zotero.org/client/release/${ZVERSION}/${ZFILE}"

echo "Installing Zotero v${ZVERSION}..."

sudo apt update
sudo apt install -y libdbus-glib-1-2 libxt6 libx11-xcb1 libasound2 libnss3 libxss1 libatk1.0-0 libatk-bridge2.0-0 libgtk-3-0 wget

if [ ! -f "$ZFILE" ]; then
  echo "Downloading Zotero..."
  wget -O "$ZFILE" "$ZURL"
else
  echo "Using existing $ZFILE"
fi

echo "Extracting..."
tar -xvjf "$ZFILE"
sudo mv Zotero_linux-x86_64 /opt/zotero

echo "Creating symlink..."
sudo ln -sf /opt/zotero/zotero /usr/local/bin/zotero

echo "Creating desktop entry..."
cat <<EOF | sudo tee /usr/share/applications/zotero.desktop > /dev/null
[Desktop Entry]
Name=Zotero
Exec=/opt/zotero/zotero
Icon=/opt/zotero/chrome/icons/default/default256.png
Type=Application
Categories=Office;Education;Research;
EOF

echo "Installation complete! Launch Zotero with: zotero &"
