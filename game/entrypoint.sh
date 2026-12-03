#!/usr/bin/env bash

cd ~/aresmush

if [ ! -d ./game/config ]; then
    cp -rv ./install/game.distr/* ./game/
fi

if [ ! -f ./game/.configured ]; then
    bundle exec rake configure host_name=127.0.0.1 && \
        sed --in-place 's/127.0.0.1/redis/' ./game/config/database.yml && \
        sed --in-place \
            -e 's/web_portal_port: 80/web_portal_port: 4200/' \
            -e "s/bind_address: ''/bind_address: 0.0.0.0/" \
            ./game/config/server.yml && \
        touch ./game/.configured
fi

if [ ! -f ./game/.initialized ]; then
    bundle exec rake init && \
        touch ./game/.initialized
fi

exec bundle exec rake startares[disableproxy] "$@"
