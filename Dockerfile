FROM alpine:3

# The base image can lag behind the package repository, so upgrade it first.
RUN apk upgrade --no-cache \
    && apk add --no-cache ca-certificates-bundle stunnel libressl openssl

COPY docker-entrypoint.sh /entrypoint.sh

VOLUME /etc/stunnel

ENTRYPOINT ["/entrypoint.sh"]
