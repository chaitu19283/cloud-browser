#!/bin/bash
set -e

export DISPLAY=:1
Xvfb :1 -screen 0 1920x1080x24 &
sleep 1

fluxbox &
sleep 1

x11vnc -display :1 -nopw -forever -shared &
sleep 1

# noVNC proxy on 6080, forwards to VNC on 5900
/opt/noVNC/utils/novnc_proxy --vnc localhost:5900 --listen 6080 &

google-chrome \
    --no-sandbox \
    --disable-dev-shm-usage \
    --user-data-dir=/profile \
    --start-maximized \
    --no-first-run \
    --disable-gpu \
    about:blank

wait
