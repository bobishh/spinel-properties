# targets: CSV::Parser::UnoptimizedStringIO#each_line CSV::Parser::UnoptimizedStringIO#eof? CSV::Parser::UnoptimizedStringIO#gets
require "csv"
source = CSV::Parser::UnoptimizedStringIO.new("a\n\nz")
p [:first, source.eof?, source.gets]
seen = []
source.each_line { |s| seen << s }
p [:tail, seen, source.eof?, source.gets]
