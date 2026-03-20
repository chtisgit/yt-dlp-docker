FROM alpine:latest
LABEL org.opencontainers.image.authors="Christian Fiedler <fdlr.christian@gmail.com>"

WORKDIR /
RUN apk add deno py3-pip sudo bash ffmpeg ; find /usr -name '__pycache__' -exec rm -Rf {} \; || :
RUN python3 -m venv venv ; . /venv/bin/activate ; pip install yt-dlp ; find /venv -name '__pycache__' -exec rm -Rf {} \; || :
RUN adduser -D downloader
COPY *.bash /

ENTRYPOINT [ "/start.bash" ]


