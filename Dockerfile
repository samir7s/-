FROM php:8.3-apache
RUN apt-get update && apt-get install -y --no-install-recommends libonig-dev default-mysql-client && docker-php-ext-install pdo_mysql mbstring && rm -rf /var/lib/apt/lists/* \
 && sed -i 's/Listen 80/Listen 8080/' /etc/apache2/ports.conf \
 && sed -i 's/:80>/:8080>/' /etc/apache2/sites-available/000-default.conf \
 && printf '<Directory /var/www/html>\nAllowOverride All\nOptions -Indexes\nRequire all granted\n</Directory>\n' > /etc/apache2/conf-available/orchard.conf \
 && a2enconf orchard
COPY public/ /var/www/html/
COPY start.sh /usr/local/bin/orchard-start
RUN chmod +x /usr/local/bin/orchard-start
EXPOSE 8080
CMD ["/usr/local/bin/orchard-start"]
