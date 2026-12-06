FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    wget gnupg ca-certificates \
    xvfb x11vnc fluxbox \
    supervisor \
    && wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /usr/share/keyrings/google-chrome.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/google-chrome.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list \
    && apt-get update && apt-get install -y google-chrome-stable \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# noVNC
RUN apt-get update && apt-get install -y git python3 python3-websockify \
    && git clone --depth 1 https://github.com/novnc/noVNC.git /opt/noVNC \
    && git clone --depth 1 https://github.com/novnc/websockify /opt/noVNC/utils/websockify \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY startup.sh /startup.sh
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
RUN chmod +x /startup.sh

EXPOSE 6080
CMD ["/startup.sh"]
