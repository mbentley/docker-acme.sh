# rebased/repackaged base image that only updates existing packages
FROM mbentley/alpine:latest
LABEL maintainer="Matt Bentley <mbentley@mbentley.net>"

# install dependencies
RUN apk --no-cache add openssl curl socat

# optionally specify a version (e.g. --build-arg ACME_VERSION=X.Y.Z); also busts the cache when the upstream version changes
ARG ACME_VERSION

# install acme.sh (the specified version if ACME_VERSION is set, otherwise the latest)
RUN apk --no-cache add jq &&\
  ACME_VERSION="${ACME_VERSION:-$(wget -q -O - https://api.github.com/repos/acmesh-official/acme.sh/releases/latest | jq -r .tag_name)}" &&\
  curl -s "https://raw.githubusercontent.com/acmesh-official/acme.sh/${ACME_VERSION}/acme.sh" > /usr/local/bin/acme.sh &&\
  chmod +x /usr/local/bin/acme.sh &&\
  apk del jq

ENTRYPOINT ["/usr/local/bin/acme.sh"]
