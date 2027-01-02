# targets: OptionParser#define_by_keywords
require "rubygems"
require "optparse/kwargs"
parser = OptionParser.new
values = {}
handler = ->(size:, name: nil) { [size, name] }
result = parser.define_by_keywords(values, handler, size: [Integer])
p [:same, result.equal?(values)]
p [:options, parser.parse(%w[--size=12 --name=small tail]), values]
begin
  parser.parse(%w[--size=invalid])
rescue OptionParser::InvalidArgument => e
  p [:invalid, e.class, values]
end
