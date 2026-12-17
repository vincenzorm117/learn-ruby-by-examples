# 174: Cleaning up with blocks
#
# The GC frees memory, but not other resources such as open files, network
# connections or locks, and it decides when on its own. Ruby's answer is a
# method that takes a block: it opens the resource, yields it, and closes it
# in an ensure, so it is closed even if the block raises.
#
# Run: ./run 174

File.open(__FILE__) do |file|
  puts file.readline
end # the file is closed here, whatever happened in the block

class Connection
  def self.open(name)
    connection = new(name)
    puts "open #{name}"
    yield connection
  ensure
    puts "closed #{name}"
  end

  def initialize(name) = @name = name
  def query(sql) = "result of #{sql}"
end

Connection.open("db") { |c| puts c.query("SELECT 1") }

begin
  Connection.open("flaky") { raise "query failed" }
rescue => e
  puts "rescued: #{e.message}"
end

# TRY IT: open a file without a block, with File.open(__FILE__), and check
# file.closed? before and after calling file.close.
