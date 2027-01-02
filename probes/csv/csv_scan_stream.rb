# targets: CSV::Parser::InputsScanner#check CSV::Parser::InputsScanner#each_line CSV::Parser::InputsScanner#eos? CSV::Parser::InputsScanner#keep_back CSV::Parser::InputsScanner#keep_drop CSV::Parser::InputsScanner#keep_end CSV::Parser::InputsScanner#keep_start CSV::Parser::InputsScanner#rest CSV::Parser::InputsScanner#scan CSV::Parser::InputsScanner#scan_all
require "csv"
inputs = [StringIO.new("ab"), StringIO.new("cd,one\ntwo")]
scan = CSV::Parser::InputsScanner.new(inputs, Encoding::UTF_8, "\n", chunk_size: 3)
p [:before, scan.eos?, scan.check(/a/)]
scan.keep_start
p [:across, scan.scan_all(/[a-z]+/), scan.keep_end]
scan.keep_start
scan.scan(/,/)
scan.keep_back
scan.keep_start
p [:repeat, scan.scan(/,/), scan.scan(/,/)]
scan.keep_drop
lines = []
scan.each_line("\n") { |line| lines << line }
p [:end, lines, scan.eos?, scan.rest]
