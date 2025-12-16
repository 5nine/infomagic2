#!/bin/bash
chromium \
  --kiosk http://localhost:3000/tv.html \
  --window-position=0,0 \
  --window-size=1920,1080 \
  --noerrdialogs \
  --disable-infobars
