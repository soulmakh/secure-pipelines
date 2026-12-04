ARG GO_IMAGE
FROM ${GO_IMAGE} AS build
WORKDIR /src
COPY main.go .
ENV CGO_ENABLED=0 GOOS=linux GOARCH=amd64
RUN mkdir -p /out && \
    go build -trimpath -buildvcs=false \
      -o /out/app main.go

FROM scratch
COPY --from=build /out/app /app
USER 65532:65532
ENTRYPOINT ["/app"]
