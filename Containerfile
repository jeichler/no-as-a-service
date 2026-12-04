FROM quay.io/fedora/nodejs-22:latest@sha256:379da7efb4c6f3b1066ac889d5feca182ba74ab0ec3962a70d0295e018e272d9 as builder
USER 0
ADD . .
RUN npm install

FROM quay.io/fedora/nodejs-22-minimal:latest@sha256:815e338440090b0243816268d26f6fd7708b1522ae790ed126b23b895679730e
COPY --from=builder $HOME $HOME
CMD npm run -d start
