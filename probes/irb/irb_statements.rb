# targets: IRB::Statement#code IRB::Statement#is_assignment? IRB::Statement#should_be_handled_by_debugger? IRB::Statement#suppresses_echo? IRB::Statement::Command#arg IRB::Statement::Command#command_class IRB::Statement::Command#is_assignment? IRB::Statement::Command#should_be_handled_by_debugger? IRB::Statement::Command#suppresses_echo? IRB::Statement::EmptyInput#code IRB::Statement::EmptyInput#is_assignment? IRB::Statement::EmptyInput#should_be_handled_by_debugger? IRB::Statement::EmptyInput#suppresses_echo? IRB::Statement::Expression#is_assignment? IRB::Statement::Expression#should_be_handled_by_debugger? IRB::Statement::Expression#suppresses_echo? IRB::Statement::IncorrectAlias#is_assignment? IRB::Statement::IncorrectAlias#message IRB::Statement::IncorrectAlias#should_be_handled_by_debugger? IRB::Statement::IncorrectAlias#suppresses_echo?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
s = IRB::Statement
base = s.new
p [:empty, base.code]
[:is_assignment?, :suppresses_echo?, :should_be_handled_by_debugger?].each do |name|
  begin
    base.public_send(name)
  rescue NotImplementedError => e
    p [name, e.class]
  end
end
bad = s::IncorrectAlias.new("absent")
cmd = s::Command.new("help foo", IRB::Command::Base, "foo")
p [bad.message, cmd.command_class, cmd.arg]
[s::EmptyInput.new, bad, cmd, s::Expression.new("a=1;", true), s::Expression.new("2 + 2", false)].each do |item|
  p [item.code, item.is_assignment?, item.suppresses_echo?, item.should_be_handled_by_debugger?]
end
