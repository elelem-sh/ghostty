# frozen_string_literal: true

require "fiddle"
require "elelem"
require_relative "ghostty/version"
require_relative "ghostty/library"
require_relative "ghostty/screen"
require_relative "ghostty/mirror"

module Elelem
  module Ghostty
    class Error < StandardError; end
  end
end

Elelem.configure do |config|
  config.stream { |io| Elelem::Ghostty::Mirror.new(io) } if Elelem::Ghostty::Library.available?
end
