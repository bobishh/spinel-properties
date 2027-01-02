# targets: Prism::ParseError#deconstruct_keys Prism::ParseError#inspect Prism::ParseError#level Prism::ParseError#location Prism::ParseError#message Prism::ParseError#type
require "prism"
["a = 1", "a =", "def f("].each do |input|
  result = Prism.parse(input)
  p [:errors, input, result.errors.size]
  result.errors.each do |error|
    p [:error, error.type, error.level, error.location.slice, error.message, error.inspect, error.deconstruct_keys(nil).keys]
  end
end
