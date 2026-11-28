FROM docker.io/library/php:8.4-apache

# Based on https://hub.docker.com/r/easyengine/php7.4/dockerfile, updated for PHP 8.4 / Debian Trixie
RUN set -ex; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        imagemagick \
        less \
        mariadb-client \
        msmtp \
        libfreetype6-dev \
        libjpeg-dev \
        libjpeg62-turbo-dev \
        libmagickwand-dev \
        libmemcached-dev \
        libxml2-dev \
        libpng-dev \
        libzip-dev \
        libssl-dev \
        unzip \
        vim \
        zip; \
    pecl install imagick memcached redis; \
    docker-php-ext-configure gd --with-freetype --with-jpeg; \
    docker-php-ext-install -j"$(nproc)" \
        bcmath \
        exif \
        gd \
        mysqli \
        opcache \
        soap \
        zip; \
    docker-php-ext-enable imagick memcached redis; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false; \
    rm -rf /var/lib/apt/lists/*

# Produktions-php.ini: ohne php.ini gilt display_errors=On, Besucher sehen dann
# PHP-Fehlermeldungen samt Serverpfaden. Fehler landen stattdessen im Container-Log.
RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY config-files/production-overrides.ini /usr/local/etc/php/conf.d/

COPY config-files/file-upload-limits.ini /usr/local/etc/php/conf.d/

RUN a2enmod rewrite
