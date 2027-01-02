# targets: Gem::DefaultUserInteraction.ui= Gem::DefaultUserInteraction.ui Gem::Command#program_name= Gem::Command#summary= Gem::Command#defaults= Gem::Command#merge_options Gem::Command#program_name Gem::Command#defaults Gem::Command#options Gem::Command#deprecated? Gem::Command#begins? Gem::Command#add_option Gem::Command#remove_option Gem::Command#deprecate_option Gem::Command#check_deprecated_options Gem::Command.add_common_option Gem::Command.extra_args= Gem::Command.add_specific_extra_args Gem::Command.build_args= Gem::Command.common_options Gem::Command.extra_args Gem::Command.build_args Gem::Command.specific_extra_args Gem::Command.specific_extra_args_hash Gem::Command#add_extra_args Gem::Command#handles? Gem::Command#handle_options Gem::Command#get_all_gem_names Gem::Command#get_all_gem_names_and_versions Gem::Command#extract_gem_name_and_version Gem::Command#get_one_gem_name Gem::Command#get_one_optional_argument Gem::Command#show_help Gem::Command#show_lookup_failure Gem::Command#when_invoked Gem::Command#invoke Gem::Command#invoke_with_build_args Gem::CommandManager#register_command Gem::CommandManager#process_args Gem::CommandManager#run Gem::CommandManager#unregister_command Gem::GemRunner#extract_build_args Gem::Command#execute
require "rubygems"
require "rubygems/command_manager"
require "rubygems/gem_runner"
require "stringio"
out = StringIO.new
err = StringIO.new
ui = Gem::StreamUI.new(StringIO.new,out,err,false)
Gem::DefaultUserInteraction.ui = ui
p Gem::DefaultUserInteraction.ui.equal?(ui)
cmd = Gem::Command.new("fixture")
cmd.program_name = "gem fixture"
cmd.summary = "Count fixture names"
cmd.defaults = {count:1}
cmd.merge_options(count:2)
p cmd.command,cmd.program_name,cmd.summary,cmd.defaults,cmd.options,cmd.deprecated?,cmd.begins?("fixture","fix")
cmd.add_option("--drop","drop") { |v,o| o[:drop] = v }
cmd.remove_option("--drop")
cmd.add_option("--count N",Integer,"number") { |v,o| o[:count] = v }
cmd.deprecate_option("--old",version:"10")
cmd.check_deprecated_options(["--old"])
p err.string.include?("deprecated")
Gem::Command.add_common_option("--common","shared") { |v,o| o[:common] = v }
Gem::Command.extra_args = ["--common"]
Gem::Command.add_specific_extra_args("fixture",["--count","4"])
Gem::Command.build_args = ["--example"]
p Gem::Command.common_options.last.first,Gem::Command.extra_args,Gem::Command.build_args,Gem::Command.specific_extra_args("fixture"),Gem::Command.specific_extra_args_hash.keys
p cmd.add_extra_args(["one"]),cmd.handles?(["--drop"]),cmd.handles?(["--count","3"])
cmd.handle_options(["demo:2.1","other"])
p cmd.get_all_gem_names,cmd.get_all_gem_names_and_versions.map { |name,version| [name,version.to_s] }
p cmd.extract_gem_name_and_version("example:1").map(&:to_s)
cmd.handle_options(["only"])
p cmd.get_one_gem_name,cmd.get_one_optional_argument
cmd.show_help
cmd.show_lookup_failure("fixture","2",[],true)
p out.string.include?("--count"),err.string.include?("fixture")
cmd.when_invoked { |opts| p opts[:args],opts[:count],opts[:build_args] }
cmd.invoke("one")
cmd.invoke_with_build_args(["two"],["--sample"])
manager = Gem::CommandManager.instance
manager.register_command(:fixture,cmd)
manager.process_args(["fixture","three"])
manager.run(["fixture","four"])
manager.unregister_command(:fixture)
p manager[:fixture]
p Gem::GemRunner.new.extract_build_args(["one","--","two"])
begin
  cmd.execute # outcome Gem::Exception
rescue Gem::Exception => ex
  p ex.message
end
