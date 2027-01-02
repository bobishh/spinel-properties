# targets: Bundler::Plugin.reset! Bundler::Plugin.add_command Bundler::Plugin.add_hook Bundler::Plugin.add_source Bundler::Plugin.command? Bundler::Plugin.exec_command Bundler::Plugin.source? Bundler::Plugin.source Bundler::Plugin.from_lock Bundler::Plugin.hook Bundler::Plugin.loaded? Bundler::Plugin.index Bundler::Plugin.list Bundler::Plugin.cache Bundler::Plugin.root Bundler::Plugin::API.command Bundler::Plugin::API.hook Bundler::Plugin::API.source Bundler::Plugin::API#method_missing Bundler::Plugin::API#cache_dir
require "bundler"
require "pathname"
class FixtureIndex
  def command_plugin(key); "fixture" if key == "demo"; end
  def source_plugin(key); "fixture" if key == "memory"; end
  def hook_plugins(event); ["fixture"]; end
  def installed_plugins; ["fixture"]; end
  def plugin_commands(name); ["demo"]; end
end
class FixtureDisplay
  attr_reader :line
  def info(s); @line = s; end
end
class DemoCommand < Bundler::Plugin::API
  def exec(command,args); [command,args]; end
end
class MemorySource
  attr_reader :options
  def initialize(options); @options = options; end
end
k = Bundler::Plugin
k.reset!
k.instance_variable_set(:@index,FixtureIndex.new)
k.instance_variable_set(:@loaded_plugin_names,["fixture"])
k.instance_variable_set(:@root,Pathname.new("owned"))
Bundler.instance_variable_set(:@settings,{plugins: true})
display = FixtureDisplay.new
Bundler.instance_variable_set(:@ui,display)
DemoCommand.command("demo")
DemoCommand.source("memory",MemorySource)
seen = []
DemoCommand.hook("before-install") { |v| seen << v }
k.hook("before-install",:arg)
k.list
p [:hooks,seen,k.index.class,k.loaded?("fixture"),k.loaded?("missing"),display.line.include?("demo")]
p [:command,k.command?("demo"),k.command?("unknown"),k.exec_command("demo",["a"])]
p [:source,k.source?("memory"),k.source("memory"),k.from_lock({"type"=>"memory","remote"=>"local"}).options["uri"]]
p [:paths,k.root.to_s,k.cache.to_s,DemoCommand.new.cache_dir.to_s,DemoCommand.new.gem_version == Bundler.gem_version]
begin
  k.add_hook("unknown") {}
rescue ArgumentError => e
  p [:bad_event,e.class]
end
begin
  k.exec_command("missing",[])
rescue Bundler::Plugin::UndefinedCommandError => e
  p [:missing,e.class]
end
