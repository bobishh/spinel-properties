# targets: ARGF.each ARGF.each_line ARGF.each_byte ARGF.each_char ARGF.each_codepoint
Encoding.default_external = Encoding::UTF_8
File.write("lines", "a\nβ\n")
ARGV.replace(["lines"])
p [:each, ARGF.each.to_a]
ARGV << "lines"
p [:lines, ARGF.each_line(chomp: true).to_a]
ARGV << "lines"
p [:bytes, ARGF.each_byte.to_a]
ARGV << "lines"
p [:characters, ARGF.each_char.to_a]
ARGV << "lines"
p [:codepoints, ARGF.each_codepoint.to_a]
