ARG NODE_VERSION=26-alpine
ARG BUF_PROTOC_ES=2.17.0
ARG PROTOC_ES_CODEC=0.1.2

FROM node:${NODE_VERSION} AS protoc
ARG BUF_PROTOC_ES
ARG PROTOC_ES_CODEC
RUN apk add --no-cache\
    bash \
    protobuf \
    protobuf-dev
RUN npm i -g @bufbuild/protoc-gen-es@$BUF_PROTOC_ES
RUN npm i -g @sokadance/protoc-gen-es-codec@$PROTOC_ES_CODEC
COPY protoc-wrapper /usr/local/bin/protoc-wrapper
ENTRYPOINT ["protoc-wrapper", "-I/usr/include"]
