FROM golang:1.27.4-alpine@sha256:70bd7ddea8b6cbe5d6943cde279d6b67feb10cc924fb9100d1d8757c1575b280
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . ./

RUN CGO_ENABLED=0 GOOS=linux go build -o dnscontrol-extended

FROM ghcr.io/dnscontrol/dnscontrol:5.11.0@sha256:101335f4113acf398033e3978ca525bda277d383f7a03b0c5587bd5ecef73a67
COPY --from=0 /app/dnscontrol-extended /usr/local/bin/dnscontrol-extended
