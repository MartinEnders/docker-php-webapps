run: build push

build:
	podman build -t martinenders/php-webapps:latest .
push:
	podman push martinenders/php-webapps:latest
