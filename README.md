# InfoMagic2

En enkel informationsskärm för Raspberry Pi 5:
- TV (HDMI): bildspel + kalender + väder
- Touch 7": styr bildspelet

## Krav
- Raspberry Pi OS Lite (64-bit)
- Node.js 18+
- Chromium

## Installera
```bash
sudo apt update
sudo apt install -y nodejs npm chromium
git clone https://github.com/DITT_KONTO/infomagic2.git
cd infomagic2/backend
npm install