NAMESPACE=dh
MODULE=serve-static
IMAGE_REPO=192.168.100.37:80
VERSION=v1.0
TAG := v1.0-a2ac0cf




run:
	@go run main.go

build:
	@CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o ./bin/${MODULE} main.go

