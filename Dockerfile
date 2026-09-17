FROM node:14.9.0-alpine3.12

LABEL maintainer "Leonardo Gatica <lgatica@protonmail.com>"

ENV VERSION=2.58.0

WORKDIR /home/node

# Install netlify-cli, jq amd curl
RUN npm i -g netlify-cli@$VERSION && apk add --no-cache jq=1.8.2-r0 curl=7.69.1-r0

# Change default user to node
USER node

CMD ["netlify-cli"]
