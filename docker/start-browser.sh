#!/usr/bin/env bash
set -euo pipefail

mkdir -p /root/.config/eltzone/themes
cp /opt/eltzone/themes/dark-blue.toml /root/.config/eltzone/themes/dark-blue.toml

DISPLAY_VALUE="${DISPLAY:-:99}"
VNC_PORT_VALUE="${VNC_PORT:-5900}"
NOVNC_PORT_VALUE="${NOVNC_PORT:-6080}"
XVFB_WHD_VALUE="${XVFB_WHD:-1440x900x24}"
DISPLAY_NUMBER="${DISPLAY_VALUE#:}"

rm -f "/tmp/.X${DISPLAY_NUMBER}-lock"

Xvfb "$DISPLAY_VALUE" -screen 0 "$XVFB_WHD_VALUE" -ac &
XVFB_PID=$!

for _ in $(seq 1 20); do
  if [ -S "/tmp/.X11-unix/X${DISPLAY_NUMBER}" ]; then
    break
  fi
  sleep 0.25
done

x11vnc \
  -display "$DISPLAY_VALUE" \
  -forever \
  -shared \
  -nopw \
  -listen 0.0.0.0 \
  -rfbport "$VNC_PORT_VALUE" &
X11VNC_PID=$!

websockify --web=/usr/share/novnc/ "$NOVNC_PORT_VALUE" "localhost:$VNC_PORT_VALUE" &
WEBSOCKIFY_PID=$!

DISPLAY="$DISPLAY_VALUE" eltzone &
APP_PID=$!

cleanup() {
  kill "$APP_PID" "$WEBSOCKIFY_PID" "$X11VNC_PID" "$XVFB_PID" 2>/dev/null || true
}

trap cleanup EXIT INT TERM

wait -n "$APP_PID" "$WEBSOCKIFY_PID" "$X11VNC_PID" "$XVFB_PID"
