# targets: Bundler::GemHelper.install_tasks Bundler::GemHelper#install Bundler::GemHelper#gemspec Bundler::GemHelper.instance= Bundler::GemHelper.tag_prefix= Bundler::GemHelper.instance Bundler::GemHelper#tag_prefix= Bundler::GemHelper.gemspec Bundler::GemHelper#base Bundler::GemHelper#spec_path Bundler::GemHelper#build_checksum Bundler::Installer#definition Bundler::Installer#post_install_messages Bundler::GemInstaller#force Bundler::GemInstaller#installer Bundler::GemInstaller#local Bundler::GemInstaller#spec Bundler::GemInstaller#standalone Bundler::GemInstaller#worker Bundler::Source::Path::Installer#spec Bundler::ParallelInstaller#size Bundler::Injector.inject Bundler::Injector#inject Bundler::Injector.remove Bundler::Injector#remove
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
File.write("Gemfile",'gem "demo", path: ".", require: false' + "\n")
require "rubygems"
require "rake"
require "bundler"
require "bundler/gem_helper"
require "bundler/definition"
require "bundler/injector"
require "bundler/installer"
require "bundler/installer/parallel_installer"
Bundler.ui = Bundler::UI::Silent.new
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Local library"
spec.authors = ["Test"]
spec.full_gem_path = Dir.pwd
File.write("demo.gemspec",spec.to_ruby)
helper = Bundler::GemHelper
# Register Rake tasks only. No package build or installation is invoked.
helper.install_tasks(dir: Dir.pwd,name: "demo")
helper.tag_prefix = "lib-"
instance = helper.instance
p [helper.gemspec.name,instance.gemspec.name,instance.base == Dir.pwd,File.basename(instance.spec_path),Rake::Task["build:checksum"].prerequisites]
File.write("demo.gem","sample")
instance.build_checksum("demo.gem")
p File.read("checksums/demo.gem.sha512").strip.length
d = Bundler.definition
d.setup_domain!(local: true)
d.resolve_with_cache!
d.lock
plan = Bundler::Installer.new(Bundler.root,d)
p [plan.definition == d,plan.post_install_messages]
work = Bundler::GemInstaller.new(spec,plan,false,1,false,true)
p [work.force,work.installer == plan,work.local,work.spec.name,work.standalone,work.worker]
p Bundler::Source::Path::Installer.new(spec).spec.name
p Bundler::ParallelInstaller.new(plan,[spec],2,false,false,local: true).size
File.write("extra.gemspec",Gem::Specification.new("extra","2.0") { |s| s.summary = "Additional"; s.authors = ["Test"] }.to_ruby)
dep = Bundler::Dependency.new("extra","~> 2",{"path"=>"."})
p Bundler::Injector.inject([dep]).map(&:name)
p File.read("Gemfile").include?("extra")
Bundler::Injector.remove(["extra"])
p File.read("Gemfile").include?("extra")
