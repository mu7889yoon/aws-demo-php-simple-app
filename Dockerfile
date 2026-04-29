FROM php:8.5-apache

LABEL maintainer="fontesj"

RUN apt-get update && apt-get install -y jq && rm -rf /var/lib/apt/lists/*

COPY index.php /var/www/html/index.php
COPY test.php /var/www/html/test.php
COPY www /var/www/html/www
COPY config.php /var/www/html/config.php

EXPOSE 80

# Start the service
CMD ["apache2-foreground"]
