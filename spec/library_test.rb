# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/elelem/ghostty"

class LibraryTest < Minitest::Test
  def test_names_every_place_it_looked
    error = assert_raises(LoadError) { Elelem::Ghostty::Library.new(paths: ["/nowhere/libghostty-vt.so.1"]) }
    assert_equal "no libghostty-vt in /nowhere/libghostty-vt.so.1", error.message
  end

  def test_unavailable_without_a_library
    refute Elelem::Ghostty::Library.available?(["/nowhere/libghostty-vt.so.1"])
  end

  def test_available_with_the_bundled_library
    assert Elelem::Ghostty::Library.available?
  end
end
