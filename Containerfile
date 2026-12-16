FROM quay.io/fedora/nodejs-22:latest@sha256:d15375ad0ba83f4db38d44cbef8cf2f1a4d127d47b5ed3729ef9e6c51c32138d as builder
USER 0
ADD . .
RUN npm install

FROM quay.io/fedora/nodejs-22-minimal:latest@sha256:c983e3042641d1b65ac6ecdf3eb47a6487faa1a56c4ead4d0dab63eced1c3a3a
COPY --from=builder $HOME $HOME
CMD npm run -d start
