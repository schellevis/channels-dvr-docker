FROM alpine:latest
RUN apk add --no-cache --update curl tzdata tini && rm -rf /var/cache/apk/*
RUN mkdir -p /channels-dvr/data /data
COPY run.sh run.sh
VOLUME ["/channels-dvr"]
ENTRYPOINT ["/sbin/tini", "--"]
CMD ./run.sh
