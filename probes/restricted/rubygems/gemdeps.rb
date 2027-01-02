# targets: Gem::RequestSet#load_gemdeps Gem::RequestSet#remote= Gem::RequestSet#development= Gem::RequestSet#development_shallow= Gem::RequestSet#ignore_dependencies= Gem::RequestSet#prerelease= Gem::RequestSet#soft_missing= Gem::RequestSet#always_install= Gem::RequestSet#remote Gem::RequestSet#development Gem::RequestSet#development_shallow Gem::RequestSet#ignore_dependencies Gem::RequestSet#prerelease Gem::RequestSet#soft_missing Gem::RequestSet#errors Gem::RequestSet#gem Gem::RequestSet#import Gem::RequestSet#git_set Gem::RequestSet#vendor_set Gem::RequestSet#source_set Gem::RequestSet#install_dir Gem::RequestSet#specs_in Gem::RequestSet::GemDependencyAPI#without_groups= Gem::RequestSet::GemDependencyAPI#installing= Gem::RequestSet::GemDependencyAPI#load Gem::RequestSet::GemDependencyAPI#source Gem::RequestSet::GemDependencyAPI#gem Gem::RequestSet::GemDependencyAPI#group Gem::RequestSet::GemDependencyAPI#platform Gem::RequestSet::GemDependencyAPI#platforms Gem::RequestSet::GemDependencyAPI#git_source Gem::RequestSet::GemDependencyAPI#git Gem::RequestSet::GemDependencyAPI#gemspec Gem::RequestSet::GemDependencyAPI#ruby Gem::RequestSet::GemDependencyAPI#find_gemspec Gem::RequestSet::GemDependencyAPI#gem_deps_file Gem::RequestSet::GemDependencyAPI#gem_git_reference Gem::RequestSet::GemDependencyAPI#git_set Gem::RequestSet::GemDependencyAPI#vendor_set Gem::RequestSet::GemDependencyAPI#without_groups Gem::RequestSet::GemDependencyAPI#dependencies Gem::RequestSet::GemDependencyAPI#requires Gem::RequestSet#pretty_print
require "rubygems"
require "rubygems/request_set"
require "rubygems/resolver"
require "pp"
File.write("fixture.gemspec",'Gem::Specification.new("fixture","1.2")')
File.write("example.rb",'gem "one", "~> 1"')
set = Gem::RequestSet.new
set.load_gemdeps("example.rb")
set.remote = false
set.development = true
set.development_shallow = false
set.ignore_dependencies = false
set.prerelease = true
set.soft_missing = true
set.always_install = []
p set.remote,set.development,set.development_shallow,set.ignore_dependencies,set.prerelease,set.soft_missing,set.always_install,set.errors
set.gem("two",">= 2")
set.import([Gem::Dependency.new("three","3")])
p set.git_set.class.name,set.vendor_set.class.name,set.source_set.class.name,set.install_dir == Gem.dir,set.specs_in(".")
File.write("other.rb",'gem "four", "4"')
api = Gem::RequestSet::GemDependencyAPI.new(set,"other.rb")
api.without_groups = [:test]
api.installing = false
api.load
api.source("https://example.invalid/")
api.gem("five","~>5",require:"fifth")
api.group(:test) { api.gem("six") }
api.platform(:ruby) { api.gem("seven") }
api.platforms(:ruby) { api.gem("eight") }
api.git_source(:custom) { |name| "https://example.invalid/#{name}" }
api.git("https://example.invalid/sample.git") { api.gem("nine") }
api.gemspec(name:"fixture")
p api.ruby(RUBY_VERSION),api.find_gemspec("fixture",".").full_name,api.gem_deps_file,api.gem_git_reference({tag:"stable"})
p api.git_set.equal?(set.git_set),api.vendor_set.equal?(set.vendor_set),api.without_groups,api.dependencies.keys,api.requires
p set.dependencies.map(&:name)
text = +""
q = PP.new(text)
q.guard_inspect_key { set.pretty_print(q) }
q.flush
p text.include?("fixture")
