# 201: Writing your own attr_accessor
#
# attr_accessor is just a class method that defines methods. You can write
# methods like it, usually called class macros, and call them in the class
# body. Put them in a module and extend it to share them.
#
# Run: ./run 201

module Validations
  def validates_presence_of(*names)
    validations.concat(names)
  end

  def validations = @validations ||= []

  def with_default(name, default)
    define_method(name) { instance_variable_get("@#{name}") || default }
    define_method("#{name}=") { |value| instance_variable_set("@#{name}", value) }
  end
end

class User
  extend Validations

  validates_presence_of :name, :email
  with_default :role, "member"

  attr_accessor :name, :email

  def valid? = self.class.validations.all? { !public_send(it).to_s.empty? }
end

user = User.new
user.name = "Ada"
p user.valid?          # false: no email
user.email = "ada@example.com"
p user.valid?          # true
p user.role            # "member"
user.role = "admin"
p user.role
p User.validations

# TRY IT: add a class macro `validates_length_of(name, max:)`.
