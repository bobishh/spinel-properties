# targets: Bundler::Thor::Base::ClassMethods#handle_no_command_error Bundler::Thor::Base::ClassMethods#commands Bundler::Thor::UndefinedCommandError#command Bundler::Thor::Base::ClassMethods#start Bundler::Thor::HiddenCommand#hidden? Bundler::Thor::Base::ClassMethods#class_exclusive_option_names Bundler::Thor::Base::ClassMethods#class_at_least_one_option_names Bundler::Thor.subcommands Bundler::Thor::Base::ClassMethods#strict_args_position Bundler::Thor::Shell#shell Bundler::Thor::Base#options Bundler::Thor::Base#args Bundler::Thor.printable_commands Bundler::Thor.desc Bundler::Thor.method_options Bundler::Thor.subcommand_classes Bundler::Thor::Base::ClassMethods#class_option Bundler::Thor::Base::ClassMethods#check_default_type Bundler::Thor::Base::ClassMethods#namespace Bundler::Thor::Util.namespace_from_thor_class Bundler::Thor::Util.snake_case Bundler::Thor::Util.find_class_and_command_by_namespace Bundler::Thor.command_exists? Bundler::Thor::Invocation#invoke Bundler::Thor::Base#parent_options= Bundler::Thor::Base::ClassMethods#remove_command Bundler::Thor::Base::ClassMethods#remove_class_option Bundler::Thor.command_help Bundler::Thor::Util.globs_for Bundler::Thor::Util.escape_globs Bundler::Thor::Util.thor_root_glob Bundler::Thor::Util.thor_root Bundler::Thor::Util.user_home Bundler::Thor::Base::ClassMethods#group Bundler::Thor::Util.escape_html Bundler::Thor::Util.ruby_command Bundler::Thor.package_name Bundler::Thor::Base::ClassMethods#attr_accessor Bundler::Thor::Base::ClassMethods#no_commands Bundler::Thor::NestedContext#enter Bundler::Thor::Base::ClassMethods#attr_reader Bundler::Thor::Base::ClassMethods#attr_writer Bundler::Thor::Base::ClassMethods#no_tasks Bundler::Thor::Base::ClassMethods#argument Bundler::Thor::Base::ClassMethods#remove_argument Bundler::Thor::Base::ClassMethods#check_default_type! Bundler::Thor::Base::ClassMethods#allow_incompatible_default_type! Bundler::Thor.check_unknown_options! Bundler::Thor::Base::ClassMethods#strict_args_position! Bundler::Thor.stop_on_unknown_option! Bundler::Thor.disable_required_check! Bundler::Thor.default_command Bundler::Thor.long_desc Bundler::Thor.method_option Bundler::Thor.register Bundler::Thor.subcommand Bundler::Thor.default_task Bundler::Thor::Base::ClassMethods#tasks Bundler::Thor::Base::ClassMethods#all_tasks Bundler::Thor::Base::ClassMethods#exit_on_failure? Bundler::Thor.deprecation_warning Bundler::Thor.printable_tasks Bundler::Thor.subtasks Bundler::Thor::Base#args= Bundler::Thor::Base#parent_options Bundler::Thor::Invocation#current_command_chain Bundler::Thor::Invocation#invoke_task Bundler::Thor::Invocation#invoke_with_padding Bundler::Thor.help Bundler::Thor::Util.thor_classes_in Bundler::Thor.task_help Bundler::Thor::Util.find_by_namespace Bundler::Thor::Util.find_class_and_task_by_namespace Bundler::Thor::Util.camel_case Bundler::Thor::Util.namespaces_in_content Bundler::Thor::Base::ClassMethods#class_exclusive Bundler::Thor::Base::ClassMethods#class_at_least_one Bundler::Thor::Base::ClassMethods#handle_no_task_error Bundler::Thor::Base::ClassMethods#handle_argument_error Bundler::Thor::Base::ClassMethods#remove_task
require "rubygems"
require "bundler"
require "bundler/vendored_thor"
require "cgi/escape"
require "stringio"
ENV["THOR_COLUMNS"] = "70"
class SampleTool < Bundler::Thor
  namespace "tool"
  package_name "Tools"
  group :tools
  attr_accessor :label
  attr_reader :mode
  attr_writer :title
  no_commands { def extra; "data"; end }
  no_tasks { def helper; "helper"; end }
  argument :temporary, required: false
  remove_argument :temporary
  class_option :color, type: :boolean
  remove_class_option :color
  check_default_type!
  allow_incompatible_default_type!
  check_unknown_options!
  strict_args_position!
  stop_on_unknown_option! :info
  disable_required_check! :info
  default_command :info
  desc "info","Show info"
  long_desc "Show printable details"
  method_option :format, type: :string
  method_options quiet: :boolean
  def info
    puts "details"
  end
  desc "hide","Hidden",hide: true
  def hide
    puts "hidden"
  end
end
class SampleGroup < Bundler::Thor
  register SampleTool, "tool","tool SUBCOMMAND","Tool commands"
end
t = Bundler::Thor
k = SampleTool
p [k.group,k.namespace,k.check_default_type,k.strict_args_position,k.default_task,k.command_exists?("info"),k.tasks.keys,k.all_tasks.keys,k.exit_on_failure?]
p [k.printable_commands.length,k.printable_tasks.length,SampleGroup.subcommands,SampleGroup.subtasks,SampleGroup.subcommand_classes.keys]
k.start(%w[info --format=text])
a = k.new
a.args = ["item"]
a.parent_options = {"mode"=>"test"}
p [a.args,a.options,a.parent_options,a.current_command_chain,k.commands["hide"].hidden?]
a.invoke(:info)
p a.current_command_chain
k.new.invoke_task(k.all_commands["info"])
k.new.invoke_with_padding(:info)
out = $stdout
$stdout = StringIO.new
a.help("info")
k.help(a.shell)
k.command_help(a.shell,"info")
k.task_help(a.shell,"info")
text = $stdout.string
$stdout = out
p [text.include?("Show printable details"),text.include?("info")]
u = t::Util
p [u.find_by_namespace("tool").name,u.namespace_from_thor_class(k),u.find_class_and_command_by_namespace("tool:info").last,u.find_class_and_task_by_namespace("tool:info").last]
p [u.camel_case("item_list"),u.snake_case("ItemList"),u.escape_globs("item[4]"),u.escape_html("<file>"),u.globs_for("tools"),File.basename(u.ruby_command),File.basename(u.thor_root),u.thor_root_glob.empty?,u.user_home == ENV["HOME"]]
p u.namespaces_in_content("class InfoTool < Bundler::Thor; end","local.thor")
p u.thor_classes_in(Object).include?(k)
k.class_option :local,type: :boolean
k.class_option :global,type: :boolean
k.class_exclusive :local,:global
k.class_at_least_one :local,:global
p [k.class_exclusive_option_names,k.class_at_least_one_option_names]
begin
  k.handle_no_command_error("absent") # outcome=ThorUndefinedCommandError
rescue t::UndefinedCommandError => e
  p e.command
end
begin
  k.handle_no_task_error("missing") # outcome=ThorUndefinedCommandError
rescue t::UndefinedCommandError => e
  p e.command
end
begin
  k.handle_argument_error(k.commands["info"],ArgumentError.new("arity"),["extra"],0) # outcome=ThorInvocationError
rescue t::InvocationError => e
  p e.class.name
end
k.remove_task("hide")
k.remove_command("info")
p k.commands.keys
