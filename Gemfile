# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

# Declare your gem's dependencies in caffeinate.gemspec.
# Bundler will treat runtime dependencies like base dependencies, and
# development dependencies will be added by default to the :development group.
gemspec

# The AngelList app runs Rails 7.0. gemfiles/rails_7_1.gemfile tests the next Rails.
gem 'rails', '~> 7.0.10'
# Rails 7.0 loads sqlite3 ~> 1.4.
gem 'sqlite3', '~> 1.4'

# Declare any dependencies that are still in development here instead of in
# your gemspec. These might include edge Rails or gems from your path or
# Git. Remember to move these dependencies to your gemspec before releasing
# your gem to rubygems.org.

# To use a debugger
# gem 'byebug', group: [:development, :test]
