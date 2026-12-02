#!/usr/bin/env bash
# Runs the suite for one Gemfile. BUNDLE_GEMFILE selects the Rails version.
set -euo pipefail

export RAILS_ENV=test
export BUNDLE_FROZEN=true

bundle install --jobs 4 --retry 3
bundle exec rails db:create db:schema:load
bundle exec rspec
