# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/elelem/ghostty"

class ScreenTest < Minitest::Test
  def screen = @screen ||= Elelem::Ghostty::Screen.new

  def test_overwrites_after_carriage_return
    assert_equal "Xb", screen.write("a\e[1;32mb\e[0m\rX").to_s
  end

  def test_vt_keeps_styles
    assert_includes screen.write("a\e[1;32mb\e[0m").to_vt, "b"
    refute_equal screen.to_s, screen.to_vt
  end

  def test_vt_replays_into_an_identical_screen
    screen.write("one\r\ntwo\e[1;1Hz")
    copy = Elelem::Ghostty::Screen.new.write(screen.to_vt)
    assert_equal screen.to_s, copy.to_s
  end
end
