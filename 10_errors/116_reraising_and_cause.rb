# 116: Passing errors on, and wrapping them
#
# A bare `raise` inside a rescue raises the same error again, after you have
# done something such as logging it. Raising a new error inside a rescue
# wraps the old one: the new error's `cause` holds the original.
#
# Run: ./run 116

class ConfigError < StandardError; end

def load_port(text)
  Integer(text)
rescue ArgumentError
  raise ConfigError, "port must be a number, got #{text.inspect}"
end

begin
  load_port("eighty")
rescue ConfigError => e
  puts e.message
  puts "caused by: #{e.cause.class}: #{e.cause.message}"
end

def risky
  yield
rescue => e
  puts "logging: #{e.message}"
  raise # the same error, passed on
end

begin
  risky { raise "disk full" }
rescue => e
  puts "caller sees: #{e.message}"
end

# TRY IT: print e.full_message for the ConfigError. It includes the cause.
