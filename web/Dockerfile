FROM node:26

EXPOSE 4200
VOLUME /ares/ares-webportal
VOLUME /ares/ares-webportal/node_modules
VOLUME /ares/aresmush/game

ARG UID=1000
ARG GID=1000
RUN deluser --remove-home node
RUN groupadd -g $GID ares && \
    useradd -d /ares -m -u $UID -g ares ares

RUN set -eux; \
    apt-get install --update -y gosu; \
    apt-get dist-clean; \
    gosu nobody true

RUN npm install -g ember-cli@4.12

COPY web/entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
