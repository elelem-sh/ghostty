# frozen_string_literal: true

module Elelem
  module Ghostty
    class Screen
      PLAIN = 0
      VT = 1
      EMIT = 1
      EXTRAS = 5
      ALL_BUT_PALETTE = 0xFFE

      def initialize(cols: 80, rows: 24, library: Library.new)
        @lib = library
        @terminal = @lib.terminal_new(cols, rows)
        @formatter = @lib.formatter_new(@terminal)
        ObjectSpace.define_finalizer(self, Library.releaser(@lib, @terminal, @formatter))
      end

      def write(bytes)
        @lib.vt_write(@terminal, bytes.to_s.b)
        self
      end

      def to_s = format(PLAIN).force_encoding(Encoding::UTF_8)
      def to_vt = format(VT, extras: ALL_BUT_PALETTE)

      private

      def format(emit, extras: 0)
        @lib.set(@formatter, EMIT, emit)
        @lib.set(@formatter, EXTRAS, extras)
        @lib.format(@formatter)
      end
    end
  end
end
