# targets: Psych::ScalarScanner#class_loader Psych::ScalarScanner#parse_int Psych::ScalarScanner#parse_time Psych::ScalarScanner#tokenize
require "psych"
loader = Psych::ClassLoader.new
s = Psych::ScalarScanner.new(loader)
p [:loader, s.class_loader.equal?(loader)]
["", "false", "~", "1_234", "012", "0x10", "1.25", "text"].each do |input|
  p [:scalar, input, s.tokenize(input)]
end
p [:integer, s.parse_int("-1_000"), s.parse_int("0xFF")]
p [:time, s.parse_time("2024-02-29T12:34:56+02:00").getutc.strftime("%F %T")]
