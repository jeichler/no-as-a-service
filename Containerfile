FROM quay.io/fedora/nodejs-22:latest@sha256:49a0021ec90ccd88367f06eb7fa7b163e796305446854a911c364db4482b8a5e as builder
USER 0
ADD . .
RUN npm install

FROM quay.io/fedora/nodejs-22-minimal:latest@sha256:815e338440090b0243816268d26f6fd7708b1522ae790ed126b23b895679730e
COPY --from=builder $HOME $HOME
CMD npm run -d start
