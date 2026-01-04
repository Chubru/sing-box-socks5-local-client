FROM golang:1.25-alpine AS build
RUN apk add --no-cache git ca-certificates
WORKDIR /src

ARG SING_BOX_VERSION=v1.12.14

RUN git clone --branch ${SING_BOX_VERSION} --depth 1 https://github.com/SagerNet/sing-box.git .
RUN go build -trimpath -tags with_wireguard,with_clash_api,with_gvisor -o /out/sing-box ./cmd/sing-box

FROM alpine
RUN apk add --no-cache ca-certificates tzdata
COPY --from=build /out/sing-box /usr/local/bin/sing-box
ENTRYPOINT ["sing-box"]
