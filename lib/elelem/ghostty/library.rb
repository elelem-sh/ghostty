# frozen_string_literal: true

module Elelem
  module Ghostty
    class Library
      P = Fiddle::TYPE_VOIDP
      SIZE = Fiddle::TYPE_SIZE_T
      INT = Fiddle::TYPE_INT
      VOID = Fiddle::TYPE_VOID
      SIGNATURES = {
        ghostty_terminal_new: [[P, P, Fiddle::TYPE_UINT16_T, Fiddle::TYPE_UINT16_T], INT],
        ghostty_terminal_vt_write: [[P, P, SIZE], VOID],
        ghostty_terminal_free: [[P], VOID],
        ghostty_formatter_terminal_new: [[P, P, P], INT],
        ghostty_formatter_set: [[P, INT, P], INT],
        ghostty_formatter_format_alloc: [[P, P, P, P], INT],
        ghostty_formatter_free: [[P], VOID],
        ghostty_free: [[P, P, SIZE], VOID]
      }.freeze

      def self.releaser(lib, terminal, formatter)
        proc do
          lib.call(:ghostty_formatter_free, formatter)
          lib.call(:ghostty_terminal_free, terminal)
        end
      end

      def initialize(path: ENV.fetch("GHOSTTY_VT_LIB", "libghostty-vt.so.1"))
        @handle = Fiddle.dlopen(path)
        @functions = SIGNATURES.to_h { |name, (args, ret)| [name, Fiddle::Function.new(@handle[name.to_s], args, ret)] }
      end

      def call(name, *args) = @functions.fetch(name).call(*args)

      def terminal_new(cols, rows) = handle_out { |out| call(:ghostty_terminal_new, nil, out, cols, rows) }
      def formatter_new(terminal) = handle_out { |out| call(:ghostty_formatter_terminal_new, nil, out, terminal) }
      def vt_write(terminal, bytes) = call(:ghostty_terminal_vt_write, terminal, bytes, bytes.bytesize)

      def set(formatter, option, value) = check(call(:ghostty_formatter_set, formatter, option, [value].pack("L")))

      def format(formatter)
        out = Fiddle::Pointer.malloc(Fiddle::SIZEOF_VOIDP, Fiddle::RUBY_FREE)
        len = Fiddle::Pointer.malloc(Fiddle::SIZEOF_SIZE_T, Fiddle::RUBY_FREE)
        check(call(:ghostty_formatter_format_alloc, formatter, nil, out, len))
        take(out.ptr, len[0, Fiddle::SIZEOF_SIZE_T].unpack1("J"))
      end

      private

      def take(buffer, size)
        return +"" if buffer.null?

        buffer[0, size].tap { call(:ghostty_free, nil, buffer, size) }
      end

      def handle_out
        out = Fiddle::Pointer.malloc(Fiddle::SIZEOF_VOIDP, Fiddle::RUBY_FREE)
        check(yield(out))
        out.ptr
      end

      def check(result)
        raise Error, "libghostty-vt returned #{result}" unless result.zero?
      end
    end
  end
end
