# syntax=docker/dockerfile:1.7

ARG PHP_BASE=php:8.4.28-apache-trixie@sha256:95c1a1dfaaffef4bcfee563838c50620457a3c00196c4bf5ddb66934d707fea2
ARG COMPOSER_BASE=composer:2@sha256:5b2137f112f939a92788ceb5e55f54859d9dbf467a44037cf7760bdda949f365
ARG BOOKSTACK_VERSION=26.12

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/bookstack-docker"

FROM ${COMPOSER_BASE} AS composer-bin

# ---- Stage 1: build hardened PHP 8.4 + Apache runtime base on Debian 13 ----
FROM ${PHP_BASE} AS php-runtime

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends ca-certificates curl tini tzdata; \
    savedAptMark="$(apt-mark showmanual)"; \
    apt-get install -y --no-install-recommends \
        libfreetype6-dev \
        libicu-dev \
        libjpeg62-turbo-dev \
        libldap2-dev \
        libpng-dev \
        libwebp-dev \
        libzip-dev; \
    docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp; \
    docker-php-ext-configure ldap; \
    docker-php-ext-install -j"$(nproc)" \
        bcmath \
        gd \
        intl \
        ldap \
        opcache \
        pdo_mysql \
        zip; \
    apt-mark auto '.*' >/dev/null; \
    printf '%s\n' "${savedAptMark}" | xargs -r apt-mark manual >/dev/null; \
    extdir="$(php -r 'echo ini_get("extension_dir");')"; \
    ldd "${extdir}"/*.so \
        | awk '/=>/ { so = $(NF-1); if (index(so, "/usr/local/") == 1) { next }; gsub("^/(usr/)?", "", so); print so }' \
        | sort -u \
        | xargs -r dpkg-query -S \
        | cut -d: -f1 \
        | sort -u \
        | xargs -rt apt-mark manual; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    a2enmod rewrite headers remoteip; \
    sed -ri 's/^Listen 80$/Listen 8080/' /etc/apache2/ports.conf

# ---- Stage 2: fetch BookStack & install production Composer vendor tree ----
FROM php-runtime AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG BOOKSTACK_VERSION
ARG DEBIAN_FRONTEND=noninteractive

COPY --from=composer-bin /usr/bin/composer /usr/local/bin/composer

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends git unzip; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${BOOKSTACK_VERSION}" https://github.com/BookStackApp/BookStack.git /var/www/bookstack; \
    composer install --working-dir=/var/www/bookstack --no-dev --no-interaction --prefer-dist --optimize-autoloader; \
    rm -rf /var/www/bookstack/.git /var/www/bookstack/tests /root/.composer; \
    install -d /opt/notices; \
    install -m 0644 /var/www/bookstack/LICENSE /opt/notices/LICENSE

# ---- Stage 3: assemble hardened rootless Apache + BookStack rootfs ---------
FROM php-runtime AS os-base

COPY --from=builder --chown=www-data:www-data /var/www/bookstack/ /var/www/bookstack/
COPY --from=builder /opt/notices/ /usr/share/doc/bookstack-notices/
COPY bookstack.conf /etc/apache2/sites-available/000-default.conf
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN set -eux; \
    install -d -o www-data -g www-data -m 0750 \
        /tmp/apache2 \
        /var/www/bookstack/storage/framework/cache/data \
        /var/www/bookstack/storage/framework/sessions \
        /var/www/bookstack/storage/framework/views \
        /var/www/bookstack/storage/logs \
        /var/www/bookstack/storage/uploads \
        /var/www/bookstack/public/uploads \
        /var/www/bookstack/bootstrap/cache; \
    php --version

# ---- Stage 4: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG BOOKSTACK_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    APACHE_RUN_DIR=/tmp/apache2 \
    APACHE_PID_FILE=/tmp/apache2/apache2.pid \
    APACHE_LOCK_DIR=/tmp/apache2/lock

WORKDIR /var/www/bookstack
VOLUME ["/var/www/bookstack/storage/uploads", "/var/www/bookstack/public/uploads", "/var/www/bookstack/themes"]
EXPOSE 8080/tcp

USER www-data

HEALTHCHECK --interval=30s --timeout=10s --start-period=45s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/status"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
CMD ["apache2-foreground"]

LABEL org.opencontainers.image.title="BookStack (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch BookStack wiki and documentation platform built from official source on Debian 13 (trixie-slim) with PHP 8.4 and Apache, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/bookstack" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${BOOKSTACK_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="php:8.4-apache-trixie" \
      io.github.dgcosenza.bookstack.upstream_version="${BOOKSTACK_VERSION}"
