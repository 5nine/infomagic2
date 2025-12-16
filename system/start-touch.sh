#!/bin/bash
chromium \
  --kiosk http://localhost:3000/touch.html \
  --window-position=1920,0 \
  --window-size=800,480 \
  --noerrdialogs \
  --disable-infobars
