# frozen_string_literal: true

# name: truncate-digest
# about: Customizes digest emails with truncated post content
# version: 1.0.0
# authors: https://github.com/cjlightnsound
# url: https://github.com/cjlightnsound/truncate-digest

enabled_site_setting :truncated_digest_enabled

after_initialize do
  load File.expand_path("lib/email_excerpt_patch.rb", __dir__)
end