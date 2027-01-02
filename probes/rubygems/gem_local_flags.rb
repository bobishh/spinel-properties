# targets: Gem.disable_system_update_message Gem.disable_system_update_message= Gem.discover_gems_on_require Gem.discover_gems_on_require= Gem.default_exec_format Gem.location_of_caller Gem.time
require "rubygems"
k = Gem
prior = k.disable_system_update_message
discovery = k.discover_gems_on_require
begin
  k.disable_system_update_message = "fixture"
  k.discover_gems_on_require = false
  p [:changed, k.disable_system_update_message, k.discover_gems_on_require]
ensure
  k.disable_system_update_message = prior
  k.discover_gems_on_require = discovery
end
p [:restored, k.disable_system_update_message == prior, k.discover_gems_on_require == discovery]
p [:flags, k.default_exec_format.include?("%s"), k.location_of_caller(0).last > 0, k.time("quiet",0,false) { 9 }]
