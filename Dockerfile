FROM ubuntu:22.04

# 1. 필수 의존성 및 Java 설치 (프로세싱 실행용)
RUN apt-get update && apt-get install -y \
    wget gdebi-core openjdk-17-jdk \
    libgl1-mesa-dri libgl1-mesa-glx libgles2-mesa \
    xvfb fluxbox x11-utils \
    && rm -rf /var/lib/apt/lists/*

# 2. KasmVNC 1.4.0 설치 (선택하신 패키지)
RUN wget https://github.com/kasmtech/KasmVNC/releases/download/v1.4.0/kasmvncserver_jammy_1.4.0_amd64.deb \
    && gdebi -n kasmvncserver_jammy_1.4.0_amd64.deb \
    && rm kasmvncserver_jammy_1.4.0_amd64.deb

# 3. 그래픽 성능 최적화 (GPU가 없으므로 EPYC CPU 코어 활용)
ENV LIBGL_ALWAYS_SOFTWARE=1
ENV GALLIUM_DRIVER=llvmpipe
ENV DISPLAY=:1

# 4. 프로세싱 다운로드 (최신 버전 예시)
RUN wget https://github.com/processing/processing4/releases/download/processing-1293-4.3/processing-4.3-linux-x64.tgz \
    && tar -xvzf processing-4.3-linux-x64.tgz -C /opt/ \
    && rm processing-4.3-linux-x64.tgz

WORKDIR /root
EXPOSE 8444
