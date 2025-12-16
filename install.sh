#!/bin/bash
set -e

echo "────────────────────────────────────"
echo "  InfoMagic2 – installation startar"
echo "────────────────────────────────────"

# Kör som pi
if [ "$USER" != "pi" ]; then
  echo "❌ Kör detta script som användaren pi"
  exit 1
fi

PROJECT_DIR="/home/pi/infomagic2"
AUTOSTART_DIR="$HOME/.config/autostart"

echo "📦 Uppdaterar system"
sudo apt update
sudo apt upgrade -y

echo "📦 Installerar paket"
sudo apt install -y \
  nodejs \
  npm \
  chromium-browser \
  git \
  unclutter

echo "📁 Säkerställer kataloger"
mkdir -p "$PROJECT_DIR"
mkdir -p "$AUTOSTART_DIR"
mkdir -p "$HOME/.config/chromium-kiosk"

echo "📦 Installerar backend-beroenden"
cd "$PROJECT_DIR/backend"
npm install

echo "⚙️ Installerar systemd-tjänst (backend)"
sudo cp "$PROJECT_DIR/system/infomagic2.service" /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable infomagic2
sudo systemctl restart infomagic2

echo "🖥️ Skapar autostart för Chromium (Bookworm)"

# ───── TV ─────
cat > "$AUTOSTART_DIR/infomagic2-tv.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=InfoMagic2 TV
Exec=/home/pi/infomagic2/system/start-tv.sh
X-GNOME-Autostart-enabled=true
EOF

# ───── TOUCH ─────
cat > "$AUTOSTART_DIR/infomagic2-touch.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=InfoMagic2 Touch
Exec=/home/pi/infomagic2/system/start-touch.sh
X-GNOME-Autostart-enabled=true
EOF

echo "🔐 Säkerställer rättigheter"
chmod +x "$PROJECT_DIR/system/"*.sh

echo "✅ Installation klar!"
echo
echo "➡️  Starta om Raspberry Pi:"
echo "    sudo reboot"
echo
echo "📺 Efter reboot ska:"
echo "   • TV visa tv.html"
echo "   • Touch visa touch.html"
echo "✨ InfoMagic2 är redo"
