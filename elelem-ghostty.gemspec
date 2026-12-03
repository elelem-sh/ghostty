# frozen_string_literal: true

require_relative "lib/elelem/ghostty/version"

Gem::Specification.new do |spec|
  spec.name = "elelem-ghostty"
  spec.version = Elelem::Ghostty::VERSION
  spec.authors = ["mo khan"]
  spec.email = ["mo@mokhan.ca"]

  spec.summary = "Mirror elelem's output into a libghostty-vt screen."
  spec.description = "Keeps a libghostty-vt screen of everything elelem prints, so a session can be redrawn."
  spec.homepage = "https://elelem.sh"
  spec.licenses = ["MIT"]
  spec.required_ruby_version = ">= 4.0.0"
  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/elelem-sh/ghostty"
  spec.metadata["rubygems_mfa_required"] = "true"

  spec.files = Dir["LICENSE.txt", "lib/**/*.rb"]
  prebuilt_for = ENV.fetch("ELELEM_GHOSTTY_PLATFORM", "")
  unless prebuilt_for.empty?
    spec.platform = prebuilt_for
    spec.files += Dir["lib/elelem/ghostty/native/*", "vendor/notices/**/*"]
    spec.files += Dir["vendor/ghostty/LICENSE", "vendor/ghostty/pkg/simdutf/vendor/LICENSE-*"]
    spec.licenses += ["Apache-2.0", "Unicode-3.0"]
  end
  spec.require_paths = ["lib"]

  spec.add_dependency "elelem", ">= 0.20", "< 1"
  spec.add_dependency "fiddle", "~> 1.1", ">= 1.1.8"
end
