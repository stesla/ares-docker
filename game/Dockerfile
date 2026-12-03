FROM ruby:3.3

EXPOSE 4201
EXPOSE 4202
EXPOSE 4203
VOLUME /home/ares/aresmush /home/ares/aresmush/game

RUN groupadd -g 1000 ares && \
    useradd -m -u 1000 -g ares ares && \
    mkdir -p /home/ares/aresmush/game

COPY aresmush/Gemfile* /home/ares/aresmush/
RUN chown -R ares:ares /home/ares/

USER ares
WORKDIR /home/ares/aresmush

ENV GEM_HOME=/usr/local/bundle
RUN echo 'PATH="$GEM_HOME/bin:$PATH"' >> /home/ares/.profile
RUN bundle install

COPY game/entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
