#!/bin/bash
set -e

echo "────────────────────────────────────"
echo "  InfoMagic2 – installation startar"
echo "────────────────────────────────────"

# Säkerställ att vi kör som pi
if [ "$USER" != "pi" ]; then
  echo "⚠️  Kör detta script som användaren pi"
  exit 1
fi

PROJECT_DIR="/home/pi/infomagic2"

echo "📦 Uppdaterar systemet"
sudo apt update
sudo apt upgrade -y

echo "📦 Installerar nödvändiga paket"
sudo apt install -y \
  nodejs \
  npm \
  chromium-browser \
  git \
  unclutter

echo "📦 Kontrollerar Node-version"
node -v || {
  echo "❌ Node.js saknas eller kunde inte startas"
  exit 1
}

echo "📁 Säkerställer projektkatalog"
mkdir -p "$PROJECT_DIR"

echo "📁 Installerar backend-beroenden"
cd "$PROJECT_DIR/backend"
npm install

echo "⚙️ Installerar systemd-tjänst"
sudo cp "$PROJECT_DIR/system/infomagic2.service" /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable infomagic2
sudo systemctl restart infomagic2

echo "🖥️ Förbereder Chromium-autostart"

AUTOSTART="$HOME/.config/lxsession/LXDE-pi"
mkdir -p "$AUTOSTART"

cat > "$AUTOSTART/autostart" <<EOF
@xset s off
@xset -dpms
@xset s noblank
@unclutter -idle 0.1

@bash $PROJECT_DIR/system/start-tv.sh
@bash $PROJECT_DIR/system/start-touch.sh
EOF

chmod +x "$PROJECT_DIR/system/"*.sh

echo "✅ Installation klar!"
echo
echo "➡️  Starta om Raspberry Pi för att köra igång systemet"
echo "➡️  Backend körs på http://localhost:3000"
echo
echo "✨ InfoMagic2 är redo att visa världen"
