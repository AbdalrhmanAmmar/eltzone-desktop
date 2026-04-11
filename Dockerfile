# ── Build stage ──────────────────────────────────────────────────────────────
FROM ubuntu:24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    curl \
    build-essential \
    libpcap-dev \
    libfontconfig1-dev \
    libxkbcommon-dev \
    libxkbcommon-x11-dev \
    libasound2-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

WORKDIR /app
COPY . .
RUN cargo build --release

# ── Runtime stage ─────────────────────────────────────────────────────────────
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    bash \
    libpcap0.8t64 \
    libfontconfig1 \
    libfreetype6 \
    libasound2t64 \
    libegl1 \
    libgl1-mesa-dri \
    libglx-mesa0 \
    libgles2 \
    libxkbcommon0 \
    libxkbcommon-x11-0 \
    libx11-6 \
    libxcb1 \
    libxcb-render0 \
    libxcb-shape0 \
    libxcb-xfixes0 \
    libxi6 \
    libxcursor1 \
    libxrandr2 \
    libxext6 \
    libxrender1 \
    libxtst6 \
    mesa-utils \
    novnc \
    websockify \
    x11vnc \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/eltzone /usr/local/bin/eltzone

RUN mkdir -p /opt/eltzone/themes /root/.config/eltzone/themes
COPY themes/dark-blue.toml /opt/eltzone/themes/dark-blue.toml
COPY themes/dark-blue.toml /root/.config/eltzone/themes/dark-blue.toml

RUN ln -sf /usr/share/novnc/vnc.html /usr/share/novnc/index.html

ENV DISPLAY=:99
ENV VNC_PORT=5900
ENV NOVNC_PORT=6080
ENV XVFB_WHD=1440x900x24
ENV LIBGL_ALWAYS_SOFTWARE=1
ENV MESA_LOADER_DRIVER_OVERRIDE=llvmpipe
ENV WGPU_BACKEND=gl

COPY docker/start-browser.sh /usr/local/bin/start-browser.sh
RUN chmod +x /usr/local/bin/start-browser.sh

EXPOSE 6080

ENTRYPOINT ["/usr/local/bin/start-browser.sh"]
