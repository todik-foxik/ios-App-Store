#!/usr/bin/env sh
# Lightweight Gradle bootstrapper. Downloads the exact distribution from gradle-wrapper.properties.
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
VERSION="8.9"
GRADLE_USER_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}"
DIST="$GRADLE_USER_HOME/manual-wrapper/gradle-$VERSION"
BIN="$DIST/bin/gradle"
if [ ! -x "$BIN" ]; then
  mkdir -p "$GRADLE_USER_HOME/manual-wrapper"
  ZIP="$GRADLE_USER_HOME/manual-wrapper/gradle-$VERSION-bin.zip"
  if [ ! -f "$ZIP" ]; then
    if command -v curl >/dev/null 2>&1; then curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ZIP"
    elif command -v wget >/dev/null 2>&1; then wget -O "$ZIP" "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip"
    else echo 'Install curl or wget to download Gradle.' >&2; exit 1; fi
  fi
  unzip -q -o "$ZIP" -d "$GRADLE_USER_HOME/manual-wrapper"
fi
exec "$BIN" -p "$APP_HOME" "$@"
