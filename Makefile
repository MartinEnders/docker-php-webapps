run: build push

build:
	podman build --format docker -t martinenders/php-webapps:latest .
push:
	podman push martinenders/php-webapps:latest
