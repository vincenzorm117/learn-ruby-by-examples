# 212: Reading and writing files
#
# File.write and File.read handle a whole file at once. File.foreach and
# File.readlines go line by line. File.open with a block (lesson 174) gives
# finer control, and closes the file for you. Dir and File also answer
# questions about paths.
#
# Run: ./run 212

require "tmpdir"

Dir.mktmpdir do |dir| # a temporary folder, deleted after the block
  path = File.join(dir, "notes.txt")

  File.write(path, "first line\nsecond line\n")
  File.write(path, "third line\n", mode: "a") # a: append

  puts File.read(path)
  p File.readlines(path, chomp: true)
  File.foreach(path).with_index(1) { |line, n| puts "#{n}: #{line}" }

  File.open(path, "w") do |file| # w: replace the contents
    file.puts "rewritten"
    file.printf("%d items\n", 3)
  end
  p File.read(path)

  p File.exist?(path), File.size(path), File.basename(path), File.extname(path)
  p Dir.children(dir)
end

# File.read("no/such/file.txt") # ERROR Errno::ENOENT: No such file or directory

# TRY IT: count the lines of this lesson's own file, using __FILE__.
