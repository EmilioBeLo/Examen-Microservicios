# /api/Dockerfile
FROM php:8.2-fpm

# Instalar dependencias del sistema y extensiones requeridas por el examen
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    libicu-dev \
    && docker-php-ext-install pdo_mysql intl zip

# Instalar Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/symfony

# Copiar el código
COPY . .

# Permisos
RUN chown -R www-data:www-data /var/www/symfony
