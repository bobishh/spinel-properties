# targets: OptionParser::AC#ac_arg_disable OptionParser::AC#ac_arg_enable OptionParser::AC#ac_arg_with
require "rubygems"
require "optparse/ac"
parser = OptionParser::AC.new
events = []
parser.ac_arg_enable("feature", "feature") { |v| events << [:feature, v] }
parser.ac_arg_disable("debug", "debug") { |v| events << [:debug, v] }
parser.ac_arg_with("backend", "backend") { |v| events << [:backend, v] }
remaining = parser.parse(%w[--enable-feature --disable-debug --with-backend=local file])
p [:parse, events, remaining]
begin
  parser.ac_arg_enable("invalid name", "bad") { nil }
rescue ArgumentError => e
  p [:invalid, e.class]
end
