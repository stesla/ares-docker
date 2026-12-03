FROM node:26

EXPOSE 4200
VOLUME /home/node/ares-webportal /home/node/ares-webportal/node_modules /home/node/aresmush/game

RUN set -eux; \
    apt-get install --update -y gosu; \
    apt-get dist-clean; \
    gosu nobody true

RUN npm install -g ember-cli@4.12


COPY web/entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
