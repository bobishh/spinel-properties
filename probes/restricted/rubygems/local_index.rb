# targets: Gem::Resolver::APISet#versions Gem::Resolver::APISpecification#spec Gem::Resolver::APISpecification#fetch_development_dependencies Gem::Resolver::IndexSpecification#spec Gem::Resolver::IndexSpecification#dependencies Gem::Resolver::IndexSpecification#required_ruby_version Gem::Resolver::IndexSpecification#required_rubygems_version Gem::Resolver::LockSet#load_spec Gem::Resolver::InstallerSet#load_spec Gem::Resolver::ActivationRequest#pretty_print
require "rubygems"
require "rubygems/resolver"
require "rubygems/spec_fetcher"
require "zlib"
require "fileutils"
require "pp"
r = Gem::Resolver
FileUtils.mkdir_p("repo/info")
File.write("repo/info/fixture","---\n1.0 library:>=1|ruby:>=3\n")
url = Gem::URI::File.build(path:File.expand_path("repo/info")+"/")
api = r::APISet.new(url)
data = api.versions("fixture").first
p data[:name],data[:number],data[:dependencies]
spec = Gem::Specification.new("fixture","1.0")
spec.add_dependency("library",">=1")
spec.add_development_dependency("tests",">=1")
path = File.join("repo",Gem::MARSHAL_SPEC_DIR)
FileUtils.mkdir_p(path)
File.binwrite(File.join(path,spec.spec_name+".rz"),Zlib.deflate(Marshal.dump(spec)))
summary = r::APISpecification.new(api,data)
p summary.spec.full_name
summary.fetch_development_dependencies
p summary.dependencies.map(&:name)
index = r::IndexSpecification.new(api,spec.name,spec.version,api.source,spec.platform)
p index.spec.full_name,index.dependencies.map(&:name),index.required_ruby_version.to_s,index.required_rubygems_version.to_s
lock = r::LockSet.new([api.source])
lock.add(spec.name,spec.version,spec.platform)
p lock.load_spec(spec.name,spec.version,spec.platform,api.source).full_name
catalog = r::InstallerSet.new(:local)
p catalog.load_spec(spec.name,spec.version,spec.platform,api.source).full_name
req = r::DependencyRequest.new(Gem::Dependency.new("fixture"),nil)
act = r::ActivationRequest.new(summary,req)
txt = +""
q = PP.new(txt)
q.guard_inspect_key { act.pretty_print(q) }
q.flush
p txt.include?("fixture")
