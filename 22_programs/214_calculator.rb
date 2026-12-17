# 214: Putting it together: a calculator
#
# This calculator reads arithmetic like "2 * (3 + 4)", from the arguments or
# line by line from standard input. It splits the text into tokens with a
# regular expression, and parses them with one method per level of
# precedence, which is called a recursive descent parser.
#
# Run: ./run 214 "2 * (3 + 4) - 10 / 4"
# Or:  ./run 214     (then type sums, one per line, and Ctrl-D to stop)

class Calculator
  class Error < StandardError; end

  TOKEN = %r{\s*(?:(\d+\.?\d*)|(.))}

  def evaluate(text)
    @tokens = tokenize(text)
    result = expression
    raise Error, "unexpected #{@tokens.first.inspect}" unless @tokens.empty?

    result
  end

  private

  def tokenize(text)
    text.strip.scan(TOKEN).map { |number, symbol| number ? Rational(number) : symbol }
  end

  # expression := term (("+" | "-") term)*
  def expression
    value = term
    while %w[+ -].include?(@tokens.first)
      value = @tokens.shift == "+" ? value + term : value - term
    end
    value
  end

  # term := factor (("*" | "/") factor)*
  def term
    value = factor
    while %w[* /].include?(@tokens.first)
      operator = @tokens.shift
      right = factor
      raise Error, "division by zero" if operator == "/" && right.zero?

      value = operator == "*" ? value * right : value / right
    end
    value
  end

  # factor := number | "-" factor | "(" expression ")"
  def factor
    case @tokens.shift
    in Rational => number then number
    in "-" then -factor
    in "("
      value = expression
      raise Error, "missing )" unless @tokens.shift == ")"

      value
    in nil then raise Error, "unexpected end of input"
    in other then raise Error, "unexpected #{other.inspect}"
    end
  end
end

def show(value) = value.denominator == 1 ? value.to_i.to_s : value.to_f.round(10).to_s

calculator = Calculator.new
inputs = ARGV.empty? ? $stdin.each_line.map(&:strip).reject(&:empty?) : [ARGV.join(" ")]
failed = false

inputs.each do |input|
  puts "#{input} = #{show(calculator.evaluate(input))}"
rescue Calculator::Error => e
  warn "#{input}: #{e.message}"
  failed = true
end

exit(!failed)

# TRY IT: add ** for powers. Where in the grammar does it belong?
