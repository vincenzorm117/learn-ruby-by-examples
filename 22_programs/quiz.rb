# Quiz 22: Programs (lessons 209-214)
#
# Replace each `todo` with your own code, then run: ./quiz 22
# Check just one challenge, such as number 3: ./quiz 22 3
# Worked answers: quiz_answers.rb, next to this file
#
# The checks pass in their own lists, input and files, in place of ARGV,
# standard input and real files, so that they can test your code.

require "optparse"
require "stringio"
require "rbconfig"

# 1. The arguments are a name and a number of times, both optional. Produce
# a hash like { name: "Ada", times: 3 }, with "world" and 1 as defaults.
# (Lesson 209)
def read_args(argv)
  todo
end

# 2. Read the options --count N (an Integer, default 1) and --verbose
# (default false) with OptionParser. Produce a pair: the options hash, and
# the arguments left over. Do not change the list you are given. (Lesson 210)
def read_options(argv)
  todo
end

# 3. Produce the sum of the numbers in the input, one per line, skipping
# blank lines. The input works like $stdin. (Lesson 211)
def sum_lines(input)
  todo
end

# 4. Produce how often each word appears in the file, ignoring case, as a
# hash. (Lesson 212)
def word_counts(path)
  todo
end

# 5. Write each line to the file, one per line, replacing what was there.
# (Lesson 212)
def write_lines(path, lines)
  todo
end

# 6. Run the Ruby code in a separate program, and produce its exit code.
# Hint: system(RbConfig.ruby, "-e", code), then $?.exitstatus. (Lesson 213)
def exit_code_of(code)
  todo
end

# 7. Calculate a sum written like "3 + 4", "10 / 2", "6 * 7" or "9 - 1":
# two integers and an operator, separated by spaces. Raise ArgumentError for
# anything else, and for division by zero. (Lesson 214)
def calculate(text)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "read_args" do
  assert_equal({ name: "Ada", times: 3 }, read_args(%w[Ada 3]))
  assert_equal({ name: "Bo", times: 1 }, read_args(%w[Bo]))
  assert_equal({ name: "world", times: 1 }, read_args([]))
end

check 2, "read_options" do
  argv = %w[--count 3 --verbose notes.txt]
  assert_equal [{ count: 3, verbose: true }, ["notes.txt"]], read_options(argv)
  assert_equal [{ count: 1, verbose: false }, []], read_options([])
  assert_equal 4, argv.size
end

check 3, "sum_lines" do
  assert_equal 6, sum_lines(StringIO.new("1\n2\n\n3\n"))
  assert_equal 0, sum_lines(StringIO.new(""))
end

check 4, "word_counts" do
  require "tempfile"
  Tempfile.create("words") do |file|
    file.write("The cat and the hat.\nThe end")
    file.flush
    assert_equal({ "the" => 3, "cat" => 1, "and" => 1, "hat" => 1, "end" => 1 }, word_counts(file.path))
  end
end

check 5, "write_lines" do
  require "tmpdir"
  Dir.mktmpdir do |dir|
    path = File.join(dir, "out.txt")
    File.write(path, "old contents\n")
    write_lines(path, %w[one two])
    assert_equal "one\ntwo\n", File.read(path)
  end
end

check 6, "exit_code_of" do
  assert_equal 0, exit_code_of("1 + 1")
  assert_equal 3, exit_code_of("exit 3")
  assert_equal 1, exit_code_of("raise 'boom'")
end

check 7, "calculate" do
  assert_equal 7, calculate("3 + 4")
  assert_equal 5, calculate("10 / 2")
  assert_equal 42, calculate("6 * 7")
  assert_equal 8, calculate("9 - 1")
  assert_raises(ArgumentError) { calculate("1 / 0") }
  assert_raises(ArgumentError) { calculate("one + 1") }
  assert_raises(ArgumentError) { calculate("1 % 2") }
end
