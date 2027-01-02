# targets: Bundler::Thor::Shell::Basic#mute? Bundler::Thor::Shell::Basic#padding Bundler::Thor::Base.register_klass_file Bundler::Thor::Base.subclasses Bundler::Thor::Base.subclass_files Bundler::Thor::Base::ClassMethods#no_commands? Bundler::Thor::Base::ClassMethods#no_commands_context Bundler::Thor::NestedContext#entered? Bundler::Thor::Base::ClassMethods#public_command Bundler::Thor::Base::ClassMethods#public_task Bundler::Thor.subtask Bundler::Thor::Group.desc Bundler::Thor::Group.invoke_from_option Bundler::Thor::Group.invocations Bundler::Thor::Group.invoke Bundler::Thor::Base::ClassMethods#check_unknown_options! Bundler::Thor::Group.command_exists? Bundler::Thor::Base::ClassMethods#check_unknown_options? Bundler::Thor::Base::ClassMethods#disable_required_check? Bundler::Thor::Base::ClassMethods#stop_on_unknown_option? Bundler::Thor::Group.invocation_blocks Bundler::Thor::Group.printable_tasks Bundler::Thor::Group.printable_commands Bundler::Thor::Invocation#invoke_all Bundler::Thor::Invocation::ClassMethods#prepare_for_invocation Bundler::Thor::Shell::Basic#say_status Bundler::Thor::Group.remove_invocation Bundler::Thor::Group.handle_argument_error Bundler::Thor::Runner.exit_on_failure? Bundler::Thor::Runner.banner Bundler::Thor::Runner#version Bundler::Thor::Runner#help Bundler::Thor#help Bundler::Thor::Command#method_exclusive_option_names Bundler::Thor::Command#method_at_least_one_option_names Bundler::Thor::Runner#list Bundler::Thor::Util.load_thorfile Bundler::Thor::Runner#installed Bundler::Thor::Group.help Bundler::Thor::Group.class_options_help Bundler::Thor::Group.get_options_from_invocations Bundler::Thor::DynamicCommand#run Bundler::Thor::Runner#method_missing Bundler::Thor::Shell::Basic#indent Bundler::Thor::Shell::Basic#mute Bundler::Thor::Shell::Terminal.unix? Bundler::Thor::Shell::HTML#set_color Bundler::Thor::Shell::HTML#ask
require "rubygems"
require "bundler"
require "bundler/vendored_thor"
require "bundler/vendor/thor/lib/thor/runner"
require "cgi/escape"
require "stringio"
ENV["THOR_COLUMNS"] = "70"
File.write("Thorfile","class LocalExample < Bundler::Thor; end")
t = Bundler::Thor
class ExampleTasks < Bundler::Thor
  desc "print_label", "Describe the selected label"
  def print_label
    puts "example"
  end
  desc "show_label", "Show a label"
  def show_label
    puts "label"
  end
end
class ChildTasks < ExampleTasks
  desc "print_label","Print a label"
  public_command :print_label
  desc "show_label","Show a label"
  public_task :show_label
end
class Toolset < Bundler::Thor
  desc "example COMMAND","Group"
  subtask "example",ExampleTasks
end
class SampleGroup < Bundler::Thor::Group
  desc "A batch of tasks"
  class_option :mode,type: :string
  invoke_from_option :mode
  invoke "example_tasks:print_label",verbose: false
  check_unknown_options!
  def final_step
    puts "done"
  end
end
group = SampleGroup
p [group.command_exists?("final_step"),group.check_unknown_options?({}),group.disable_required_check?("final_step"),group.stop_on_unknown_option?("final_step"),group.invocations.keys,group.invocation_blocks,group.printable_tasks.size,group.printable_commands.size]
group.new.invoke_all
group.remove_invocation(:mode, "example_tasks:print_label")
begin
  group.handle_argument_error(group.commands["final_step"],ArgumentError.new("arity"),[],1) # outcome=ArgumentError
rescue ArgumentError => e
  p e.class.name
end
runner = t::Runner.new
p [t::Runner.exit_on_failure?,t::Runner.banner(t::Runner.commands["version"])]
runner.version
stdout = $stdout
$stdout = StringIO.new
runner.help("version")
runner.list("example_tasks")
runner.installed
group.help(runner.shell)
text = $stdout.string
$stdout = stdout
p [text.include?("version"),text.include?("print_label"),text.include?("A batch of tasks")]
t::DynamicCommand.new("example_tasks:show_label").run(runner)
basic = t::Shell::Basic.new
basic.indent(2) { p basic.padding }
basic.mute { p basic.mute? }
p !!t::Shell::Terminal.unix?
html = t::Shell::HTML.new
p html.set_color("<title>",:green)
begin
  html.ask("Continue?") # outcome=NotImplementedError
rescue NotImplementedError => e
  p e.class.name
end
