# targets: CSV::Parser::Scanner#each_line CSV::Parser::Scanner#keep_back CSV::Parser::Scanner#keep_drop CSV::Parser::Scanner#keep_end CSV::Parser::Scanner#keep_start CSV::Parser::Scanner#scan_all
require "csv"
scan = CSV::Parser::Scanner.new("abc,def\nnext")
scan.keep_start
p [:match, scan.scan_all(/\w+/), scan.keep_end]
scan.keep_start
scan.scan_all(/,/)
scan.keep_back
scan.keep_start
p [:repeat, scan.scan_all(/,/), scan.scan_all(/,/)]
scan.keep_drop
lines = []
scan.each_line("\n") { |line| lines << line }
p [:tail, lines]
