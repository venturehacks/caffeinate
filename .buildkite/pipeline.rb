# frozen_string_literal: true

require 'buildkite_utils'

# .ruby-version follows the AngelList app. One step for each Rails version that the app runs or will run.
RUBY_IMAGE = "ruby:#{File.read(File.expand_path('../.ruby-version', __dir__)).strip}-bookworm"
GEMFILES = {
  'rails_7_0' => 'Gemfile',
  'rails_7_1' => 'gemfiles/rails_7_1.gemfile',
}.freeze

builder = BuildkiteUtils::PipelineBuilder.new

GEMFILES.each do |name, gemfile|
  builder.upload_steps(
    BuildkiteUtils.kubernetes_command_with_pod_spec(
      step: :test,
      name: name,
      command: '.buildkite/rspec.sh',
      skip_checkout: false,
      image: RUBY_IMAGE,
      env: { 'BUNDLE_GEMFILE' => gemfile },
      timeout_in_minutes: 10,
    )
  )
end

builder.wait_for_completion
