# targets: Bundler::Runtime#setup Bundler::Runtime#require Bundler::Runtime#cache Bundler::Source::Path#cache Bundler::Runtime#prune_cache Bundler::CLI#clean Bundler::CLI::Clean#run Bundler::Runtime#clean Bundler::Runtime#requires Bundler::SharedHelpers#with_clean_git_env
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
File.write("Gemfile",'gem "demo", path: "project"')
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/clean"
require "bundler/definition"
require "bundler/runtime"
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Local library"
spec.authors = ["Test"]
Dir.mkdir("project")
File.write("project/demo.gemspec",spec.to_ruby)
Dir.mkdir("project/lib")
File.write("project/lib/demo.rb","module SampleLibrary; NAME = 'Demo'; end")
Bundler.ui = Bundler::UI::Silent.new
Bundler.settings.set_command_option(:path,File.expand_path("vendor"))
d = Bundler.definition
d.setup_domain!(local: true)
d.resolve_with_cache!
d.lock
runtime = Bundler.load
runtime.cache(nil,true)
p Bundler.app_cache.directory?
command = Bundler::CLI.new([],{"dry-run"=>true},current_command: Bundler::CLI.all_commands.fetch("clean"))
raise unless command.options[:"dry-run"]
Bundler.ui = Bundler::UI::Silent.new
command.clean
begin
  runtime.requires # outcome=NoMethodError
rescue NoMethodError => e
  raise unless e.name == :requires
  p [e.class.name,e.name]
end
ENV["GIT_DIR"] = "fixture"
Bundler::SharedHelpers.with_clean_git_env { p ENV.key?("GIT_DIR") }
p ENV["GIT_DIR"]
runtime.setup(:default)
p runtime.require(:default).map(&:name)
p SampleLibrary::NAME
