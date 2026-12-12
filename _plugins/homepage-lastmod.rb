#!/usr/bin/env ruby
#
# Expose the latest commit that touched the homepage as `site.homepage_commit`.

HOMEPAGE_SOURCES = %w[index.html _data/timeline.yml _data/projects.yml].freeze

Jekyll::Hooks.register :site, :after_init do |site|
  hash, date = `git log -1 --format="%H%n%cs" -- #{HOMEPAGE_SOURCES.join(' ')}`.split("\n")
  next if hash.nil? || date.nil?

  username = site.config.dig('github', 'username')
  site.config['homepage_commit'] = {
    'month' => date[0, 7],
    'url' => "https://github.com/#{username}/#{username}.github.io/commit/#{hash}"
  }
end
