# targets: Bundler.reset! Bundler.reset_rubygems! Bundler.configure_custom_gemfile Bundler.configure Bundler.bin_path
require "bundler"
require "pathname"
b = Bundler
b.instance_variable_set(:@settings,{})
b.instance_variable_set(:@configure,:configured)
b.instance_variable_set(:@bin_path,Pathname.new("fixture/bin"))
p [:cached,b.configure,b.bin_path.to_s,b.configure_custom_gemfile("")]
b.instance_variable_set(:@rubygems,nil)
p [:absent,b.reset_rubygems!]
b.reset!
p [:cleared,b.instance_variable_get(:@bin_path),b.instance_variable_get(:@configure)]
