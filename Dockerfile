FROM node:14.9.0-alpine3.12

LABEL maintainer "Leonardo Gatica <lgatica@protonmail.com>"

ENV VERSION=2.58.0

WORKDIR /home/node

# Install netlify-cli, jq amd curl
RUN npm i -g netlify-cli@$VERSION && apk add --no-cache jq=1.6-r1 curl=8.22.0-r0

# Change default user to node
USER node

CMD ["netlify-cli"]
