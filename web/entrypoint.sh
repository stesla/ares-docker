#!/usr/bin/env bash

chown node:node /home/node/ares-webportal/node_modules

cd /home/node/ares-webportal
gosu node:node /usr/bin/env bash -c bin/devportal
