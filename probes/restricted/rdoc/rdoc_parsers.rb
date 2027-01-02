# targets: RDoc::Parser#file_name RDoc::Parser.alias_extension RDoc::Parser.check_modeline RDoc::Parser.parse_files_matching RDoc::Parser::C#content= RDoc::Parser::C#do_boot_defclass RDoc::Parser::C#enclosure_dependencies RDoc::Parser::C#handle_singleton RDoc::Parser::C#known_classes RDoc::Parser::C#missing_dependencies RDoc::Parser::C#rb_scan_args RDoc::Parser::ChangeLog#continue_entry_body RDoc::Parser::ChangeLog#create_document RDoc::Parser::ChangeLog#create_entries RDoc::Parser::ChangeLog#create_items RDoc::Parser::ChangeLog#group_entries RDoc::Parser::ChangeLog#parse_date RDoc::Parser::ChangeLog#parse_entries RDoc::Parser::ChangeLog#scan RDoc::Parser::ChangeLog::Git#create_entries RDoc::Parser::ChangeLog::Git#parse_entries RDoc::Parser::ChangeLog::Git#parse_info RDoc::Parser::ChangeLog::Git::LogEntry#accept RDoc::Parser::ChangeLog::Git::LogEntry#aref RDoc::Parser::ChangeLog::Git::LogEntry#author RDoc::Parser::ChangeLog::Git::LogEntry#author= RDoc::Parser::ChangeLog::Git::LogEntry#base RDoc::Parser::ChangeLog::Git::LogEntry#base= RDoc::Parser::ChangeLog::Git::LogEntry#commit RDoc::Parser::ChangeLog::Git::LogEntry#commit= RDoc::Parser::ChangeLog::Git::LogEntry#contents RDoc::Parser::ChangeLog::Git::LogEntry#contents= RDoc::Parser::ChangeLog::Git::LogEntry#date RDoc::Parser::ChangeLog::Git::LogEntry#date= RDoc::Parser::ChangeLog::Git::LogEntry#email RDoc::Parser::ChangeLog::Git::LogEntry#email= RDoc::Parser::ChangeLog::Git::LogEntry#label RDoc::Parser::ChangeLog::Git::LogEntry#level RDoc::Parser::ChangeLog::Git::LogEntry#pretty_print RDoc::Parser::ChangeLog::Git::LogEntry#text RDoc::Parser::ChangeLog::Git::LogEntry.[] RDoc::Parser::ChangeLog::Git::LogEntry.inspect RDoc::Parser::ChangeLog::Git::LogEntry.keyword_init? RDoc::Parser::ChangeLog::Git::LogEntry.members RDoc::Parser::ChangeLog::Git::LogEntry.new RDoc::Parser::Markdown#scan RDoc::Parser::PrismRuby#call_node_name_arguments RDoc::Parser::PrismRuby#handle_meta_method_comment RDoc::Parser::PrismRuby#parse_comment_tomdoc RDoc::Parser::PrismRuby#resolve_constant_path RDoc::Parser::PrismRuby::RDocVisitor#visit_unless_node RDoc::Parser::PrismRuby::RDocVisitor::MethodSignatureVisitor#params RDoc::Parser::PrismRuby::RDocVisitor::MethodSignatureVisitor#visit_def_node RDoc::Parser::RBS#scan RDoc::Parser::RD#scan RDoc::Parser::RipperStateLex::Token#char_no= RDoc::Parser::RipperStateLex::Token#kind= RDoc::Parser::RipperStateLex::Token#line_no= RDoc::Parser::RipperStateLex::Token#state RDoc::Parser::RipperStateLex::Token#state= RDoc::Parser::RipperStateLex::Token#text RDoc::Parser::RipperStateLex::Token#text= RDoc::Parser::RipperStateLex::Token.[] RDoc::Parser::RipperStateLex::Token.inspect RDoc::Parser::RipperStateLex::Token.keyword_init? RDoc::Parser::RipperStateLex::Token.members RDoc::Parser::Ruby#error RDoc::Parser::Ruby#get_constant RDoc::Parser::Ruby#get_method_container RDoc::Parser::Ruby#make_message RDoc::Parser::Ruby#parse_call_parameters RDoc::Parser::Ruby#parse_class_singleton RDoc::Parser::Ruby#parse_comment RDoc::Parser::Ruby#parse_comment_attr RDoc::Parser::Ruby#parse_comment_ghost RDoc::Parser::Ruby#parse_comment_tomdoc RDoc::Parser::Ruby#parse_included_with_activesupport_concern RDoc::Parser::Ruby#parse_meta_attr RDoc::Parser::Ruby#parse_meta_method RDoc::Parser::Ruby#parse_meta_method_name RDoc::Parser::Ruby#parse_meta_method_params RDoc::Parser::Ruby#parse_method_dummy RDoc::Parser::Ruby#skip_for_variable RDoc::Parser::Ruby#skip_method RDoc::Parser::Ruby#skip_optional_do_after_expression RDoc::Parser::Ruby#suppress_parents RDoc::Parser::Ruby#tk_nl? RDoc::Parser::Ruby#warn RDoc::Parser::RubyTools#get_tk_until RDoc::Parser::RubyTools#peek_read RDoc::Parser::Simple#content
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/parser/changelog"
require "rdoc/parser/markdown"
require "rdoc/parser/rd"
require "rdoc/parser/ruby"
require "rdoc/parser/prism_ruby"
require "rdoc/parser/c"
require "rdoc/parser/simple"
require "rdoc/discover"
require "pp"
opt = RDoc::Options.new
opt.quiet = true
store = RDoc::Store.new(opt)
stats = RDoc::Stats.new(store,10,0)
parser = RDoc::Parser
create = lambda do |type,name,content|
  file = store.add_file(name,parser:type)
  type.new(file,content.dup,opt,stats)
end
File.write("note.txt","-*- Ruby -*-\n")
p [parser.alias_extension("rb","example"),parser.check_modeline("note.txt")]
parser::Simple.parse_files_matching(/\.note$/)
simple = create.call(parser::Simple,"sample.note","Read me")
p [simple.file_name,simple.content]
[[parser::Markdown,"doc.md","# Title"],[parser::RD,"guide.rd","= Test"],[parser::RBS,"types.rbs","class Shape\n  def area: () -> Integer\nend\n"]].each do |type,file,source|
  create.call(type,file,source).scan
  p [file,store.find_file_named(file).comment.class.name]
end
log = create.call(parser::ChangeLog,"ChangeLog","2025-03-01  Example\n\t* file.rb: More tests\n\t  for arrays\n")
entries = log.parse_entries
groups = log.group_entries(entries)
p [log.parse_date("2025-03-01").year,groups.keys,log.create_document(groups).parts.size,log.create_entries(entries).size,log.create_items(entries.first.last).items.size,log.scan.name]
p log.continue_entry_body([+"lib (one)"],"(two): continuation")
git = create.call(parser::ChangeLog,"ChangeLog.git","base-url = local/\ncommit 12345678901234567890\nAuthor: Person <person@example.invalid>\nDate: 2025-03-02\n\n    More examples\n")
git.parse_entries
git.parse_info("base-url = change/%s")
g = git.create_entries(git.parse_entries).first
entry = parser::ChangeLog::Git::LogEntry
copy = entry.new(*g.to_a)
p [entry.members,entry.inspect,entry.keyword_init?,entry[*g.to_a].label,g.aref,g.level,g.text]
entry.members.each { |k| copy.public_send("#{k}=",g.public_send(k)); p [k,copy.public_send(k)==g.public_send(k)] }
visitor = RDoc::Markup::ToTest.new(opt)
visitor.start_accepting
copy.accept(visitor)
p visitor.end_accepting
copy.pretty_print(PP.new(+""))
c = create.call(parser::C,"class.c","")
c.content = 'cShape = boot_defclass("Shape", 0);'
c.do_boot_defclass
c.handle_singleton("sShape","cShape")
p [c.known_classes["cShape"],c.enclosure_dependencies.size,c.missing_dependencies.size,c.rb_scan_args('rb_scan_args(argc, argv, "11", &a, &b)'),c.rb_scan_args("")]
tokens = parser::RipperStateLex::Token
tok = tokens[1,0,:on_ident,"foo",1]
p [tokens.inspect,tokens.keyword_init?,tokens.members,tok.state,tok.text]
tok.char_no = 1
tok.kind = :on_const
tok.line_no = 2
tok.state = 2
tok.text = "Shape"
p tok.to_a
source = <<~'RUBY'
  module Notes
    unless false
      SIZE = 10
    end
    def self.print_size
      SIZE
    end
    for i in [1,2] do
      i
    end
    def inner
      def inside; end
    end
  end
  class << Notes
    def bar; end
  end
  def Notes.run; end
RUBY
ruby = create.call(parser::Ruby,"sample.rb",source)
ruby.scan
top = store.find_file_named("sample.rb")
notes = top.find_module_named("Notes")
p [ruby.make_message("end"),ruby.tk_nl?(tok),notes.name]
ruby.warn("example")
begin
  ruby.error("end of input") # outcome: system_exit
rescue SystemExit => e
  p e.status
end
i = 0
fragment = lambda { |str| create.call(parser::Ruby,"f#{i+=1}.rb",str) }
p fragment.call("Shape::Size;").get_constant
p fragment.call("one two").get_tk_until(nil).map { |tk| tk[:text] }
p ruby.peek_read
call = fragment.call("(1, 2)\n")
p call.parse_call_parameters(call.get_tk)
fragment.call("a in list\n").skip_for_variable
fragment.call("foo do\nend\n").skip_optional_do_after_expression
fragment.call("(n)\nend\n").parse_method_dummy(notes)
fragment.call("(n)\nend\n").skip_method(notes)
ruby.suppress_parents(notes,top)
fragment.call("do\nend\n").parse_included_with_activesupport_concern(notes,RDoc::Comment.new("Example"))
comment = ->(str) { RDoc::Comment.new(str.dup,top) }
ruby.parse_comment(notes,tok,comment.call("# :method: call\n# Call it.\n"))
ruby.parse_comment_attr(notes,"attr_reader","size",comment.call("Length"))
ruby.parse_comment_ghost(notes,+"# Ready","ready?",0,1,comment.call("Ready"))
ruby.parse_comment_tomdoc(notes,tok,comment.call("No signature"))
fragment.call(":cost\n").parse_meta_attr(notes,false,tok,comment.call("# :attr_reader: cost\n"))
fragment.call(":size\n").parse_meta_method(notes,false,tok,comment.call("# :method: height\n"))
prism = create.call(parser::PrismRuby,"visitor.rb",source)
prism.scan
node = Prism.parse("attr_reader :foo, 'bar'").value.statements.body.first
p [prism.call_node_name_arguments(node),prism.resolve_constant_path("Notes::SIZE")]
prism.handle_meta_method_comment(comment.call("length"),{"attr_reader"=>["length",1]},node)
prism.parse_comment_tomdoc(top,comment.call("No signature"),1,1)
signature = parser::PrismRuby::RDocVisitor::MethodSignatureVisitor.new
signature.visit_def_node(Prism.parse("def size(x); end").value.statements.body.first)
p signature.params
RDoc::Markup::Parser.parse("Example\n\n  puts 1\n")
