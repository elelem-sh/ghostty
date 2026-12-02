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
  mirror = Elelem::Ghostty::Mirror.new($stdout)
  config.output { Elelem::Terminal.new(stream: mirror) }
  at_exit { File.write(ENV["GHOSTTY_SCREEN"], mirror.screen.to_s) if ENV["GHOSTTY_SCREEN"] }
end
