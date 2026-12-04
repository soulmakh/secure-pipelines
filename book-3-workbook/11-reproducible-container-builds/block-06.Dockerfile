ARG GO_IMAGE
FROM ${GO_IMAGE} AS build
WORKDIR /src
COPY main.go .
ENV CGO_ENABLED=0 GOOS=linux GOARCH=amd64
RUN mkdir -p /out && \
    go build -trimpath -buildvcs=false \
      -o /out/app main.go
RUN date -u +%s > /out/build-time

FROM scratch
COPY --from=build /out/app /app
COPY --from=build /out/build-time /build-time
USER 65532:65532
ENTRYPOINT ["/app"]
