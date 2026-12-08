FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /my_app

CMD ["/my_app"]