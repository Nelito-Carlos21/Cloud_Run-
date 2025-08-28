build:
	docker build -t cloudrun-sample:local .

run:
	docker run -p 8080:8080 cloudrun-sample:local
