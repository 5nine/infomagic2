#!/bin/bash

sleep 5

chromium \
  --kiosk \
  --noerrdialogs \
  --disable-infobars \
  --disable-session-crashed-bubble \
  --disable-gpu \
  --disable-software-rasterizer \
  --password-store=basic \
  --use-mock-keychain \
  --user-data-dir=/home/pi/.config/chromium-kiosk \
  http://localhost:3000/touch.html
