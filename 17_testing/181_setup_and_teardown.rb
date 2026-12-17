# 181: Shared set-up with setup and teardown
#
# `setup` runs before each test and `teardown` after each one, even when the
# test fails. Instance variables set in setup are visible in the test. Every
# test gets a fresh object, so tests cannot affect each other.
#
# Run: ./run 181

require "minitest/autorun"
require "tmpdir"
require "fileutils"

class Notebook
  def initialize(path) = @path = path
  def add(line) = File.write(@path, "#{line}\n", mode: "a")
  def lines = File.exist?(@path) ? File.readlines(@path, chomp: true) : []
end

class NotebookTest < Minitest::Test
  def setup
    @dir = Dir.mktmpdir           # a new empty folder for each test
    @notebook = Notebook.new(File.join(@dir, "notes.txt"))
  end

  def teardown
    FileUtils.remove_entry(@dir)  # tidy up, whatever happened
  end

  def test_starts_empty
    assert_empty @notebook.lines
  end

  def test_adds_lines_in_order
    @notebook.add("first")
    @notebook.add("second")
    assert_equal %w[first second], @notebook.lines
  end
end

# TRY IT: print @dir in setup, and run the tests twice. Is it ever the same?
