FROM php:8.4-apache-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates fonts-dejavu-core libzip-dev libpng-dev libjpeg62-turbo-dev libfreetype6-dev poppler-utils \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j2 gd pdo_mysql zip \
    && rm -rf /var/lib/apt/lists/* \
    && a2enmod rewrite headers access_compat \
    && cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" \
    && printf 'upload_max_filesize=10M\npost_max_size=16M\nsession.cookie_secure=1\n' > "$PHP_INI_DIR/conf.d/app.ini"
ENV SIGNATURE_FONT_PATH=/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf
WORKDIR /var/www/html
COPY . .
RUN sed -i 's|^ErrorDocument 403 .*|ErrorDocument 403 /pages/403.php|' .htaccess \
    && printf '\nRewriteRule ^(storage|app|vendor)(/|$) - [F,L]\n' >> .htaccess \
    && mkdir -p storage/documents storage/signatures && chown -R www-data:www-data storage \
    && php -l includes/config.php && php -l includes/db.php \
    && php -r 'foreach (["pdo_mysql","curl","mbstring","gd","zip"] as $ext) if (!extension_loaded($ext)) exit(1);'
EXPOSE 10000
CMD ["sh","-ec","sed -i \"s/^Listen 80$/Listen ${PORT:-10000}/\" /etc/apache2/ports.conf; sed -i \"s/:80>$/:${PORT:-10000}>/\" /etc/apache2/sites-available/000-default.conf; exec apache2-foreground"]
