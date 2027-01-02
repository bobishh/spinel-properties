# targets: OptionParser#on OptionParser#on_head OptionParser#on_tail OptionParser#order OptionParser#order! OptionParser#parse OptionParser#parse! OptionParser#permute OptionParser#permute! OptionParser#default_argv OptionParser#default_argv= OptionParser#raise_unknown OptionParser#raise_unknown= OptionParser#require_exact OptionParser#require_exact= OptionParser#candidate OptionParser#additional_message
require "optparse"
parser = OptionParser.new
seen = []
parser.on_head("-v", "--verbose") { seen << :v }
parser.on("--count=N", Integer) { |n| seen << n }
parser.on_tail("-x") { seen << :x }
args = ["-v", "arg", "--count=2", "--", "-x"]
p [:order, parser.order(args), parser.order!(args.dup), args]
p [:permute, parser.permute(args), parser.permute!(args.dup), args, seen]
parser.default_argv = ["-x", "end"]
p [:parse, parser.parse(["--count=-1"]), parser.parse!, parser.default_argv, seen]
p [:candidate, parser.candidate("--verb"), parser.additional_message(:long,"verbos").to_s.include?("verbose")]
parser.require_exact = true
parser.raise_unknown = true
begin
  parser.parse!(["--verb"])
rescue OptionParser::ParseError => e
  p [:bad, parser.require_exact, parser.raise_unknown, e.class]
end
