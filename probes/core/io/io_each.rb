# targets: IO#each IO#each_line IO#each_byte IO#each_char IO#each_codepoint IO#gets IO#readlines
File.write("data", "é\n\nend")
File.open("data", "r:UTF-8") do |io|
  a = []
  io.each { |s| a << s }
  p [:lines, a, io.gets]
  io.rewind
  p [:first, io.gets(chomp: true), io.readlines(chomp: true)]
  io.rewind
  p [:paragraph, io.each_line("").to_a]
  io.rewind
  p [:bytes, io.each_byte.to_a]
  io.rewind
  p [:characters, io.each_char.to_a]
  io.rewind
  p [:points, io.each_codepoint.to_a, io.each_codepoint.to_a]
end
