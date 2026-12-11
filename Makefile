PHP_VERSION ?= 8.6
PHP_CONTAINER = -w /app -v .:/app shinsenter/php:$(PHP_VERSION)-cli

define run_composer_script
@docker run --rm --entrypoint sh -v /app/vendor $(PHP_CONTAINER) -ec '\
	echo "Installing dependencies..." && \
	composer --working-dir=/app update --quiet --no-interaction --prefer-dist && \
	exec composer --working-dir=/app run-script $(1)'
endef

php:
	docker run --rm -it $(PHP_CONTAINER) /bin/sh

test:
	$(call run_composer_script,test)

stan:
	$(call run_composer_script,stan)

check-style:
	$(call run_composer_script,check-style)

fix-style:
	$(call run_composer_script,fix-style)

build:
	$(call run_composer_script,fix-style)

.PHONY: php test stan check-style fix-style build
