# Imagem base com PHP 7.1, Apache, Composer e outras ferramentas.

FROM php:7.1-apache

# Instala extensões comuns
RUN set -eux; \
    sed -i 's|deb.debian.org/debian|archive.debian.org/debian|g; s|security.debian.org/debian-security|archive.debian.org/debian-security|g' /etc/apt/sources.list; \
    sed -i '/buster-updates/d' /etc/apt/sources.list; \
    apt-get -o Acquire::Check-Valid-Until=false update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    libicu-dev \
    libmagickwand-dev \
    zip \
    unzip \
    curl \
    nano \
    iputils-ping \
    poppler-utils \
    wget \
    && docker-php-ext-install \
        pdo \
        pdo_mysql \
        mbstring \
        exif \
        pcntl \
        bcmath \
        gd \
        zip \
        intl \
        calendar

# Define locale como UTF-8
RUN apt-get install -y locales \
    && sed -i '/pt_BR.UTF-8/s/^# //g' /etc/locale.gen \
    && locale-gen pt_BR.UTF-8

ENV LANG=pt_BR.UTF-8
ENV LANGUAGE=pt_BR:pt
ENV LC_ALL=pt_BR.UTF-8

# Instala a extensão Imagick via PECL
RUN pecl install imagick && docker-php-ext-enable imagick

# Ativa o mod_rewrite do Apache
RUN a2enmod rewrite

# Instala o Composer 2
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Copia o arquivo de configuração do PHP
RUN cp /usr/local/etc/php/php.ini-production /usr/local/etc/php/php.ini

EXPOSE 80

# Define diretório de trabalho
WORKDIR /var/www/html
