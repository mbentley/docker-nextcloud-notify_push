FROM scratch
LABEL maintainer="Matt Bentley <mbentley@mbentley.net>"
LABEL org.opencontainers.image.source="https://github.com/mbentley/docker-nextcloud-notify_push"

ARG NOTIFY_PUSH_VER="1.5.0"
LABEL org.opencontainers.image.version="${NOTIFY_PUSH_VER}"
ADD --chmod=555 "https://github.com/nextcloud/notify_push/releases/download/v${NOTIFY_PUSH_VER}/notify_push-x86_64-unknown-linux-musl" /notify_push

USER 33:33
ENTRYPOINT ["/notify_push"]
CMD ["--help"]
