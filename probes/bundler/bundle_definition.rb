# targets: Bundler.load Bundler.definition Bundler.locked_gems Bundler.environment Bundler::RubygemsIntegration#all_specs
require "bundler"
b = Bundler
definition = Struct.new(:locked_gems).new([:demo])
b.instance_variable_set(:@root,"fixture")
b.instance_variable_set(:@definition,definition)
b.instance_variable_set(:@settings,{})
b.instance_variable_set(:@locked_gems,definition.locked_gems)
p [:definition,b.definition(nil,nil).equal?(definition),b.locked_gems]
begin
  b.environment
rescue Bundler::RemovedError => e
  p [:removed, e.message.include?("environment")]
end
begin
  b.rubygems.all_specs
rescue Bundler::RemovedError => e
  p [:removed, e.message.include?("all_specs")]
end
b.instance_variable_set(:@load, :fixture)
p [:cached,b.load]
