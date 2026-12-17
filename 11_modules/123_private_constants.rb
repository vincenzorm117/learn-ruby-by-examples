# 123: Hiding parts of a module
#
# Everything in a module is public unless you say otherwise.
# `private_constant` hides a constant or class from code outside the module,
# so you can change it later without breaking anyone. Private class methods
# are hidden with `private_class_method`.
#
# Run: ./run 123

module Password
  MIN_LENGTH = 8
  COMMON = %w[password 12345678 qwertyui].freeze
  private_constant :COMMON

  def self.strong?(text)
    text.length >= MIN_LENGTH && !common?(text)
  end

  def self.common?(text) = COMMON.include?(text.downcase)
  private_class_method :common?
end

p Password.strong?("password")   # false
p Password.strong?("correct horse battery")
p Password::MIN_LENGTH

# p Password::COMMON # ERROR NameError: private constant Password::COMMON referenced
# Password.common?("x") # ERROR NoMethodError: private method 'common?' called for module Password

# TRY IT: make MIN_LENGTH private as well.
