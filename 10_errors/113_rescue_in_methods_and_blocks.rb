# 113: rescue without begin
#
# A method body works as a begin block: rescue, else and ensure can go
# straight inside the def. Blocks written with do ... end can do the same.
# A rescue modifier at the end of a line gives a fallback value, but catches
# every StandardError, so use it sparingly.
#
# Run: ./run 113

def read_number(text)
  Integer(text)
rescue ArgumentError
  nil
end

p read_number("42"), read_number("forty-two")

%w[1 2 x 4].each do |s|
  puts 10 / Integer(s)
rescue ArgumentError
  puts "skipping #{s.inspect}"
end

value = Integer("nope") rescue -1
p value

# TRY IT: change "x" to "0". Which error is it, and is it handled?
