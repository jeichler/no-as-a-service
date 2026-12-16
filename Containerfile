FROM quay.io/fedora/nodejs-22:latest@sha256:4cec46df7f8877984a36cfa9e90951f05f49898a0b9f619bb54810c5ba3b0507 as builder
USER 0
ADD . .
RUN npm install

FROM quay.io/fedora/nodejs-22-minimal:latest@sha256:815e338440090b0243816268d26f6fd7708b1522ae790ed126b23b895679730e
COPY --from=builder $HOME $HOME
CMD npm run -d start
