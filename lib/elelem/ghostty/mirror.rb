# frozen_string_literal: true

module Elelem
  module Ghostty
    class Mirror
      attr_reader :screen

      def initialize(stream, screen: Screen.new(cols: Mirror.width(stream)))
        @stream = stream
        @screen = screen
      end

      def self.width(stream)
        stream.winsize[1]
      rescue StandardError
        80
      end

      def print(*texts)
        texts.each { |text| @screen.write(text.to_s.gsub(/(?<!\r)\n/, "\r\n")) }
        @stream.print(*texts)
      end

      def flush = @stream.flush
      def winsize = @stream.winsize
    end
  end
end
