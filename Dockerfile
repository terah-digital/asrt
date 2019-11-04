FROM php:7.2-cli-stretch

COPY ./ /src
RUN apt-get update -y \
    && apt-get install -y build-essential git  libzip-dev zip \
    && docker-php-ext-configure zip --with-libzip \
    && docker-php-ext-install -j$(nproc) zip
RUN git clone git://github.com/phalcon/php-zephir-parser.git \
    && cd php-zephir-parser \
    && /usr/local/bin/phpize \
    && ./configure --with-php-config=/usr/local/bin/php-config \
    && make \
    && make install \
    && pecl install xdebug psr \
    && docker-php-ext-enable zephir_parser xdebug zip psr
RUN curl -sS https://getcomposer.org/installer | php \
    && mv $(pwd)/composer.phar /usr/local/bin/composer \
    && chmod +x /usr/local/bin/composer \
    && composer global require phalcon/zephir \
    && sed -i "s#sudo make install#make install#g" /root/.composer/vendor/phalcon/zephir/Library/Compiler.php \
    && echo "" >> /root/.bashrc \
    && echo 'export PATH="/root/.composer/vendor/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"' >> /root/.bashrc
RUN cd /src/src/terah/terah \
    && /root/.composer/vendor/bin/zephir fullclean \
    && /root/.composer/vendor/bin/zephir build \
    && echo "extension=terah.so" > /usr/local/etc/php/conf.d/terah.ini

CMD ["php"]

