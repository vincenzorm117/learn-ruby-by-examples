# 200: Answering any method with method_missing
#
# When no method matches, Ruby calls `method_missing` with the name and the
# arguments, which normally raises NoMethodError. Override it to handle whole
# families of names. Always pair it with `respond_to_missing?`, and call
# super for names you do not handle.
#
# Run: ./run 200

class Config
  def initialize(settings) = @settings = settings

  def method_missing(name, *args)
    key = name.to_s.delete_suffix("?").to_sym
    return super unless @settings.key?(key) # unknown: the usual error

    name.end_with?("?") ? !!@settings[key] : @settings[key]
  end

  def respond_to_missing?(name, include_private = false)
    @settings.key?(name.to_s.delete_suffix("?").to_sym) || super
  end
end

config = Config.new(host: "localhost", port: 8080, debug: false)
p config.host       # "localhost"
p config.port       # 8080
p config.debug?     # false
p config.respond_to?(:port) # true, thanks to respond_to_missing?

# config.colour # ERROR NoMethodError: undefined method 'colour' for an instance of Config

# method_missing is slower than a real method, and harder to read: define
# methods with define_method instead when you know the names in advance.

# TRY IT: remove respond_to_missing?. What does respond_to?(:port) say now?
