# targets: Bundler::Thor::Command#name Bundler::Thor::Command#description Bundler::Thor::Command#long_description Bundler::Thor::Command#wrap_long_description Bundler::Thor::Command#usage Bundler::Thor::Command#options Bundler::Thor::Command#options_relation Bundler::Thor::Command#ancestor_name Bundler::Thor::Command#name= Bundler::Thor::Command#description= Bundler::Thor::Command#long_description= Bundler::Thor::Command#wrap_long_description= Bundler::Thor::Command#usage= Bundler::Thor::Command#options= Bundler::Thor::Command#options_relation= Bundler::Thor::Command#ancestor_name=
require "rubygems"
require "bundler"
require "bundler/vendored_thor"
item = Bundler::Thor::Command.new(:list, "List items", nil, false, "list")
p [item.name, item.description, item.long_description, item.wrap_long_description, item.usage, item.options, item.options_relation, item.ancestor_name]
item.name = "show"
item.description = "Show item"
item.long_description = "Show one item by key."
item.wrap_long_description = true
item.usage = "show KEY"
item.options = { verbose: true }
item.options_relation = { exclusive: [] }
item.ancestor_name = "catalog"
p [item.name, item.description, item.long_description, item.wrap_long_description, item.usage, item.options, item.options_relation, item.ancestor_name]
