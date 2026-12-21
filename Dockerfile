FROM golang:1.27.4-alpine@sha256:70bd7ddea8b6cbe5d6943cde279d6b67feb10cc924fb9100d1d8757c1575b280
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . ./

RUN CGO_ENABLED=0 GOOS=linux go build -o dnscontrol-extended

FROM ghcr.io/dnscontrol/dnscontrol:5.13.0@sha256:231b14457dd9b8c9b5ff8441cb2fe956dafa434568e63956b2c55e09b5afb8f1
COPY --from=0 /app/dnscontrol-extended /usr/local/bin/dnscontrol-extended
