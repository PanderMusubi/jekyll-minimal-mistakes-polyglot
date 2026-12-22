#!/usr/bin/env sh
set -e

if ! dpkg -s ruby-dev >/dev/null 2>&1; then
    sudo apt-get -y install ruby-dev
fi
if ! dpkg -s ruby-bundler >/dev/null 2>&1; then
    sudo apt-get -y install ruby-bundler
fi
rm -rf .bundle vendor .jekyll-cache Gemfile.lock
bundle config set --local path 'vendor/bundle'
bundle install
