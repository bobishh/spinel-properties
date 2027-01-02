# targets: IRB::SourceFinder#find_source IRB::WorkSpace#code_around_binding IRB::Command::Whereami#execute IRB::Command::ShowSource#execute IRB::Command::Help#execute IRB::Command::Context#execute IRB::Irb#handle_exception
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
File.write("case.txt", "1 + 2\n")
io = IRB::FileInputMethod.new("case.txt")
ws = IRB::WorkSpace.new(binding)
session = IRB::Irb.new(ws, io)
c = session.context
IRB.conf[:MAIN_CONTEXT] = c
require "stringio"
src = "class LocalTarget\n  def item\n    5\n  end\nend\nbinding\n"
File.write("example.rb", src)
local = IRB::WorkSpace.new(ws.evaluate(src, "example.rb", 1))
p local.code_around_binding.include?("def item")
c.replace_workspace(local)
finder = IRB::SourceFinder.new(c)
p [finder.find_source("LocalTarget#item").line, finder.find_source("absent_method")]
m = IRB::Command
m::Whereami.new(c).execute("")
m::ShowSource.new(c).execute("LocalTarget#item")
m::Help.new(c).execute("not_a_command")
out = StringIO.new
orig = $stdout
begin
  $stdout = out
  m::Context.new(c).execute("")
ensure
  $stdout = orig
end
p out.string.include?("conf.echo=")
err = ArgumentError.new("bad")
err.set_backtrace(["sample.rb:1", "sample.rb:2"])
session.handle_exception(err)
