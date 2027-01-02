# targets: Bundler::FileUtils.private_module_function Bundler::Plugin.add_command Bundler::Plugin.add_source Bundler::RubygemsIntegration#ui=
require "bundler"
module Bundler::FileUtils
  def fixture_status = :ready
end
f = Bundler::FileUtils
f.private_module_function(:fixture_status)
p [f.private_instance_methods(false).include?(:fixture_status), f.respond_to?(:fixture_status), f.send(:fixture_status)]
class ProbeCommand
  def exec(name, args) = [name,args]
end
class ProbeSource
end
k = Bundler::Plugin
k.reset!
class LocalIndex
  def command_plugin(name) = "fixture"
  def source_plugin(name) = "fixture"
end
k.instance_variable_set(:@index,LocalIndex.new)

k.add_command("probe",ProbeCommand)
k.add_source("ram",ProbeSource)
p [k.exec_command("probe",[1]),k.source("ram").name]
require "rubygems/user_interaction"
ui = Object.new
r = Bundler.rubygems
r.ui = ui
p Gem::DefaultUserInteraction.ui.equal?(ui)
