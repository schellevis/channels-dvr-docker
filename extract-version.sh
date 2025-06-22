#!/bin/sh
apk info chromium | head -n 1 | cut -d- -f2 > /chromium-version

echo "Chromium version: $(cat /chromium-version)"
