# targets: Gem::Resolver::LockSet#add Gem::Resolver::LockSpecification#add_dependency Gem::Resolver::LockSpecification#sources Gem::Resolver::LockSpecification#spec Gem::Resolver::Specification#local? Gem::Resolver::Specification#installable_platform? Gem::Resolver::LockSet#specs Gem::Resolver::LockSet#find_all Gem::Resolver::Specification#name Gem::Resolver::Specification#fetch_development_dependencies Gem::Resolver::Set#remote= Gem::Resolver::Set#errors= Gem::Resolver::Set#prerelease= Gem::Resolver::Set#remote Gem::Resolver::Set#remote? Gem::Resolver::Set#errors Gem::Resolver::Set#prerelease Gem::Resolver::APISet#uri Gem::Resolver::APISet#dep_uri Gem::Resolver::APISet#source Gem::Resolver::APISet#prefetch Gem::Resolver::APISet#prefetch_now Gem::Resolver::APISet#find_all Gem::Resolver::APISet::GemParser#parse Gem::Resolver::APISpecification.new Gem::Resolver::Specification#version Gem::Resolver::Specification#platform Gem::Resolver::Specification#full_name Gem::Resolver::Specification#dependencies Gem::Resolver::Specification#required_ruby_version Gem::Resolver::Specification#required_rubygems_version Gem::Resolver::APISpecification#== Gem::Resolver::APISpecification#hash Gem::Resolver::APISpecification#source Gem::Resolver::APISpecification#installable_platform? Gem::Resolver::GitSet#root_dir= Gem::Resolver::GitSet#add_git_gem Gem::Resolver::GitSet#add_git_spec Gem::Resolver::GitSpecification#add_dependency Gem::Resolver::GitSpecification#== Gem::Resolver::GitSet#root_dir Gem::Resolver::GitSet#need_submodules Gem::Resolver::GitSet#repositories Gem::Resolver::GitSet#specs Gem::Resolver::GitSet#prefetch Gem::Resolver::GitSet#find_all Gem::Resolver::VendorSet#add_vendor_gem Gem::Resolver::VendorSet#find_all Gem::Resolver::VendorSpecification#== Gem::Resolver::VendorSet#specs Gem::Resolver::VendorSet#load_spec Gem::Resolver::CurrentSet#find_all Gem::Resolver::InstalledSpecification#== Gem::Resolver::InstalledSpecification#source Gem::Resolver::InstalledSpecification#installable_platform? Gem::Resolver::IndexSpecification#== Gem::Resolver::IndexSpecification#hash Gem::Resolver::IndexSpecification#inspect Gem::Resolver::BestSet#pick_sets Gem::Resolver::BestSet#prefetch Gem::Resolver::BestSet#find_all Gem::Resolver::SourceSet#add_source_gem Gem::Resolver::SourceSet#prefetch Gem::Resolver::SourceSet#find_all Gem::Resolver.compose_sets Gem::Resolver::ComposedSet#remote= Gem::Resolver::ComposedSet#prerelease= Gem::Resolver::ComposedSet#prefetch Gem::Resolver::ComposedSet#sets Gem::Resolver::ComposedSet#errors Gem::Resolver::ComposedSet#find_all Gem::Resolver::LockSet#pretty_print Gem::Resolver::LockSpecification#pretty_print Gem::Resolver::APISet#pretty_print Gem::Resolver::APISpecification#pretty_print Gem::Resolver::GitSet#pretty_print Gem::Resolver::GitSpecification#pretty_print Gem::Resolver::VendorSet#pretty_print Gem::Resolver::InstalledSpecification#pretty_print Gem::Resolver::IndexSpecification#pretty_print Gem::Resolver::BestSet#pretty_print
require "rubygems"
require "rubygems/vendor/uri/lib/uri"
require "rubygems/resolver"
require "pp"
r = Gem::Resolver
src = Gem::Source.new("https://example.invalid/")
dep = Gem::Dependency.new("fixture","~>1")
req = r::DependencyRequest.new(dep,nil)
lock = r::LockSet.new([src])
locked = lock.add("fixture","1.2","ruby").first
locked.add_dependency(Gem::Dependency.new("library","2"))
p locked.sources.map { |s| s.uri.to_s },locked.spec.full_name,locked.local?,locked.installable_platform?,lock.specs.length,lock.find_all(req).map(&:name)
locked.fetch_development_dependencies
api = r::APISet.new("https://example.invalid/info/")
api.remote = false
api.errors = []
api.prerelease = true
p api.remote,api.remote?,api.errors,api.prerelease,api.uri.to_s,api.dep_uri.to_s,api.source.uri.to_s
api.prefetch([req])
api.prefetch_now
p api.find_all(req)
parser = r::APISet::GemParser.new
p parser.parse("1.0-ruby lib:>=1&<3|ruby:>=3")
data = {name:"fixture",number:"1.2",platform:"ruby",dependencies:[["library",">=1, <3"]],requirements:{ruby:">=3",rubygems:">=3"}}
summary = r::APISpecification.new(api,data)
p summary.name,summary.version.to_s,summary.platform.to_s,summary.full_name,summary.dependencies.map(&:to_s),summary.required_ruby_version.to_s,summary.required_rubygems_version.to_s
p summary == summary.dup,summary.hash == summary.dup.hash,summary.source.uri.to_s,summary.installable_platform?
git = r::GitSet.new
git.root_dir = "local-gems"
git.remote = false
repo = "https://example.invalid/fixture.git"
git.add_git_gem("fixture",repo,"main",false)
gs = git.add_git_spec("fixture","1.2",repo,"main",false)
gs.add_dependency(Gem::Dependency.new("library","2"))
p gs == gs.dup,git.root_dir,git.need_submodules,git.repositories,git.specs.keys
git.prefetch([req])
p git.find_all(req).map(&:name)
File.write("fixture.gemspec",'Gem::Specification.new("fixture","1.2")')
vendor = r::VendorSet.new
v = vendor.add_vendor_gem("fixture",".")
vs = vendor.find_all(req).first
p vs == vs.dup,vendor.specs.keys,vendor.load_spec(v.name,v.version,v.platform,vs.source).full_name
current = r::CurrentSet.new
p current.find_all(req).length
installed = r::InstalledSpecification.new(current,v)
p installed == installed.dup,installed.source.class.name,installed.installable_platform?
index = r::IndexSpecification.new(api,v.name,v.version,src,v.platform)
p index == index.dup,index.hash == index.dup.hash,index.inspect.include?("fixture")
best = r::BestSet.new(Gem::SourceList.from([]))
best.pick_sets
best.prefetch([req])
p best.find_all(req)
specific = r::SourceSet.new
specific.add_source_gem("other","https://example.invalid/")
specific.prefetch([req])
p specific.find_all(req)
combined = r.compose_sets(vendor,lock)
combined.remote = false
combined.prerelease = true
combined.prefetch([req])
p combined.sets.map { |s| s.class.name },combined.errors,combined.find_all(req).map(&:full_name)
[lock,locked,api,summary,git,gs,vendor,installed,index,best].each do |item|
  text = +""
  q = PP.new(text)
  q.guard_inspect_key { item.pretty_print(q) }
  q.flush
  p item.class.name,!text.empty?
end
