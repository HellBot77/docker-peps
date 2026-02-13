FROM alpine/git AS base

ARG TAG=latest
RUN git clone https://github.com/python/peps.git && \
    cd peps && \
    ([[ "$TAG" = "latest" ]] || git checkout ${TAG})
    # rm -rf .git

FROM --platform=$BUILDPLATFORM python AS build

WORKDIR /peps
COPY --from=base /git/peps .
RUN make html

FROM joseluisq/static-web-server

COPY --from=build /peps/build ./public
