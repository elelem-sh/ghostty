# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/elelem/ghostty"

class LibraryTest < Minitest::Test
  def test_names_every_place_it_looked
    error = assert_raises(LoadError) { Elelem::Ghostty::Library.new(paths: ["/nowhere/libghostty-vt.so.1"]) }
    assert_equal "no libghostty-vt in /nowhere/libghostty-vt.so.1", error.message
  end
end
