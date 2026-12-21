FROM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . ./

RUN CGO_ENABLED=0 GOOS=linux go build -o dnscontrol-extended

FROM ghcr.io/dnscontrol/dnscontrol:5.13.0@sha256:231b14457dd9b8c9b5ff8441cb2fe956dafa434568e63956b2c55e09b5afb8f1
COPY --from=0 /app/dnscontrol-extended /usr/local/bin/dnscontrol-extended
