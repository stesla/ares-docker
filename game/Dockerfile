FROM ruby:3.3

EXPOSE 4201
EXPOSE 4202
EXPOSE 4203
VOLUME /ares/aresmush
VOLUME /ares/aresmush/game

ARG UID=1000
ARG GID=1000
RUN groupadd -g $GID ares && \
    useradd -d /ares -m -u $UID -g ares ares

RUN set -eux; \
    apt-get install --update -y gosu; \
    apt-get dist-clean; \
    gosu nobody true

RUN mkdir /ares/aresmush
COPY aresmush/Gemfile* /ares/aresmush/
RUN chown -R ares:ares /ares/

USER ares
WORKDIR /ares/aresmush
ENV GEM_HOME=/usr/local/bundle
RUN echo 'PATH="$GEM_HOME/bin:$PATH"' >> /ares/.profile
RUN bundle install

USER root
COPY game/entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
