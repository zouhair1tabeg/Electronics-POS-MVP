# Stage 1: Build Environment
FROM ubuntu:20.04 AS build-env

# Prerequisites
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    openjdk-11-jdk \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set up new user
WORKDIR /home/developer

# Download Flutter SDK
ENV FLUTTER_CHANNEL="stable"
ENV FLUTTER_VERSION="3.19.0"
ENV FLUTTER_HOME="/home/developer/flutter"

RUN git clone https://github.com/flutter/flutter.git -b $FLUTTER_CHANNEL $FLUTTER_HOME

# Add flutter to path
ENV PATH="$FLUTTER_HOME/bin:$FLUTTER_HOME/bin/cache/dart-sdk/bin:$PATH"

# Run flutter doctor
RUN flutter doctor -v

# Copy files
COPY . /app/
WORKDIR /app/

# Get dependencies
RUN flutter pub get

# Build APK (Example for Android)
# Note: You need to mount key.properties and keystore for release builds usually.
# For debug:
RUN flutter build apk --debug

# Stage 2: We can stop here or provide a way to extract the APK.
# To retrieve the APK:
# docker run --name flutter_build electronics_pos_img
# docker cp flutter_build:/app/build/app/outputs/flutter-apk/app-debug.apk .
