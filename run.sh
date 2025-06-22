#!/bin/sh
set -e
if [ ! -x /channels-dvr/latest/channels-dvr ]; then
  echo Installing Channels DVR..
  curl -f -s https://getchannels.com/dvr/setup.sh | DOWNLOAD_ONLY=1 sh
fi

ARGS="-dir /channels-dvr/data"
if [ -n "$CHANNELS_HOST" ]; then
  ARGS="$ARGS -host $CHANNELS_HOST"
fi
if [ -n "$CHANNELS_PORT" ]; then
  ARGS="$ARGS -port $CHANNELS_PORT"
fi


cd /channels-dvr/data
echo Running Channels DVR..
exec ../latest/channels-dvr $ARGS
