# 210: Options like --verbose with OptionParser
#
# Most command-line tools take options such as -v or --count 3. OptionParser,
# in the standard library, reads them from ARGV, converts their values, and
# writes a --help message for you. What is left in ARGV afterwards are the
# plain arguments.
#
# Run: ./run 210 --count 2 --shout Ada
# Also try: ./run 210 --help

require "optparse"

options = { count: 1, shout: false }

parser = OptionParser.new do |opts|
  opts.banner = "Usage: greet [options] NAME"

  opts.on("-c", "--count N", Integer, "How many times to greet") { options[:count] = it }
  opts.on("-s", "--shout", "Greet in capitals") { options[:shout] = true }
  opts.on("-h", "--help", "Show this help") do
    puts opts
    exit
  end
end

begin
  parser.parse!
rescue OptionParser::ParseError => e
  warn e.message
  warn parser
  exit 1
end

name = ARGV.first || "world"
greeting = "Hello, #{name}!"
greeting = greeting.upcase if options[:shout]
options[:count].times { puts greeting }

# TRY IT: run ./run 210 --count lots, and read the error.
