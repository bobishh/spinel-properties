# targets: RDoc::Markup::Parser::MyStringScanner#pos RDoc::Markup::Parser::MyStringScanner#scan RDoc::Markup::Parser::MyStringScanner#[] RDoc::Markup::Parser::MyStringScanner#matched RDoc::Markup::Parser::MyStringScanner#newline! RDoc::Markup::Parser::MyStringScanner#eos? RDoc::Markup::Parser#setup_scanner RDoc::Markup::Parser#tokenize RDoc::Markup::Parser#peek_token RDoc::Markup::Parser#get RDoc::Markup::Parser#unget RDoc::Markup::Parser#build_heading RDoc::Markup::Parser#skip RDoc::Markup::Parser#build_paragraph RDoc::Markup::Parser#parse_text RDoc::Markup::Parser#build_list RDoc::Markup::Parser#build_verbatim RDoc::Markup::Parser#parse RDoc::Markup::Parser.parse RDoc::Markup::PreProcess#options= RDoc::Markup::PreProcess#handle_directive RDoc::Markup::PreProcess#parse_comment RDoc::Markup::PreProcess#run_pre_processes RDoc::Markup::PreProcess#handle RDoc::Markup::PreProcess#run_post_processes RDoc::Markup::PreProcess.post_processors
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/markup"
m = RDoc::Markup
scanner = m::Parser::MyStringScanner.new("word\n")
p [scanner.pos,scanner.scan(/(\w+)/),scanner[1],scanner.matched,scanner.pos]
scanner.scan(/\n/)
scanner.newline!
p [scanner.pos,scanner.eos?]
parser = m::Parser.new
parser.setup_scanner("test")
parser.tokenize("= Guide\n\nFirst line\nNext line\n")
p parser.peek_token
token = parser.get
parser.unget
p [token,parser.get]
p parser.build_heading(1).text
parser.skip(:NEWLINE,false)
p parser.build_paragraph(0).text
fresh = m::Parser.new
fresh.tokenize("Text here\n")
doc = m::Document.new
fresh.parse_text(doc,0)
p doc.parts.first.text
list_parser = m::Parser.new
list_parser.tokenize("* One\n* Two\n")
p list_parser.build_list(0).items.size
verbatim = m::Parser.new
verbatim.tokenize("  value = 2\n")
p verbatim.build_verbatim(0).text
sample = "== Sample\n\nOne.\n"
complete = m::Parser.new
complete.tokenize(sample)
p complete.parse(m::Document.new).parts.map { |part| part.class.name }
p m::Parser.parse(sample).parts.size
pre = m::PreProcess.new("sample.rb",["."])
pre.options = RDoc::Options.new
method = RDoc::AnyMethod.new("def area","area")
p pre.handle_directive("", "args", "(side)",method)
p [method.params,pre.parse_comment("# :markup: rdoc\n# body",2,:ruby)]
p pre.run_pre_processes("# :args: (left,right)\n# note",method,1,:ruby)
note = RDoc::Comment.new("# Text")
p pre.handle(note,method).to_s
pre.run_post_processes(note,method)
p [m::PreProcess.post_processors.size,method.params]
