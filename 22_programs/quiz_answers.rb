# Worked answers for quiz 22: Programs
#
# There is often more than one good answer. If the checks pass, yours is fine.

require "optparse"
require "stringio"
require "rbconfig"

# 1. The arguments are a name and a number of times, both optional. Produce
# a hash like { name: "Ada", times: 3 }, with "world" and 1 as defaults.
# (Lesson 209)
def read_args(argv)
  { name: argv[0] || "world", times: Integer(argv[1] || "1") }
end

# 2. Read the options --count N (an Integer, default 1) and --verbose
# (default false) with OptionParser. Produce a pair: the options hash, and
# the arguments left over. Do not change the list you are given. (Lesson 210)
def read_options(argv)
  options = { count: 1, verbose: false }
  rest = OptionParser.new do |opts|
    opts.on("--count N", Integer) { options[:count] = it }
    opts.on("--verbose") { options[:verbose] = true }
  end.parse(argv)
  [options, rest]
end

# 3. Produce the sum of the numbers in the input, one per line, skipping
# blank lines. The input works like $stdin. (Lesson 211)
def sum_lines(input)
  input.each_line.map(&:strip).reject(&:empty?).sum { Integer(it) }
end

# 4. Produce how often each word appears in the file, ignoring case, as a
# hash. (Lesson 212)
def word_counts(path)
  File.read(path).downcase.scan(/[a-z']+/).tally
end

# 5. Write each line to the file, one per line, replacing what was there.
# (Lesson 212)
def write_lines(path, lines)
  File.write(path, lines.map { "#{it}\n" }.join)
end

# 6. Run the Ruby code in a separate program, and produce its exit code.
# Hint: system(RbConfig.ruby, "-e", code), then $?.exitstatus. (Lesson 213)
def exit_code_of(code)
  system(RbConfig.ruby, "-e", code, err: File::NULL)
  $?.exitstatus
end

# 7. Calculate a sum written like "3 + 4", "10 / 2", "6 * 7" or "9 - 1":
# two integers and an operator, separated by spaces. Raise ArgumentError for
# anything else, and for division by zero. (Lesson 214)
def calculate(text)
  case text.split
  in [a, "+" | "-" | "*" | "/" => operator, b]
    left = Integer(a)
    right = Integer(b)
    raise ArgumentError, "division by zero" if operator == "/" && right.zero?

    left.public_send(operator, right)
  else
    raise ArgumentError, "cannot read #{text.inspect}"
  end
end
