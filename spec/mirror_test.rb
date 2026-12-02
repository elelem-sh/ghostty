# frozen_string_literal: true

require "minitest/autorun"
require "stringio"
require_relative "../lib/elelem/ghostty"

class MirrorTest < Minitest::Test
  def setup
    @stream = StringIO.new(+"")
    @mirror = Elelem::Ghostty::Mirror.new(@stream)
  end

  def test_passes_bytes_through
    @mirror.print("hi\n")
    assert_equal "hi\n", @stream.string
  end

  def test_newline_starts_a_fresh_line
    @mirror.print("one\ntwo")
    assert_equal "one\ntwo", @mirror.screen.to_s
  end

  def test_records_what_the_client_types
    mirror = Elelem::Ghostty::Mirror.new(StringIO.new("y\n"))
    assert_equal ["y\n", "y"], [mirror.gets, mirror.screen.to_s]
  end

  def test_redraw_clears_and_repaints_without_recording
    @mirror.print("one")
    @stream.string = +""
    @mirror.redraw
    assert_equal ["\e[2J#{@mirror.screen.to_vt}", "one"], [@stream.string, @mirror.screen.to_s]
  end
end
