# targets: Gem::Resolver::LocalSpecification#pretty_print Gem::Resolver::ActivationRequest#download Gem::Resolver::Specification#download Gem::RemoteFetcher#download Gem::RemoteFetcher#download_to_cache
require "rubygems"
require "rubygems/package"
require "rubygems/package/old"
require "rubygems/spec_fetcher"
require "rubygems/resolver"
require "fileutils"
require "pp"
Gem.load_yaml
spec = Gem::Specification.new("fixture","1")
archive = "MD5SUM = nil\n__END__\n#{spec.to_yaml}---\n[]\n---\n"
FileUtils.mkdir_p("repo/gems")
path = File.join("repo","gems",spec.file_name)
File.write(path,archive)
source = Gem::Source::SpecificFile.new(path)
local = Gem::Resolver::LocalSpecification.new(Gem::Resolver::Set.new,source.spec,source)
txt = +""
q = PP.new(txt)
q.guard_inspect_key { local.pretty_print(q) }
q.flush
p txt.include?(spec.file_name)
req = Gem::Resolver::DependencyRequest.new(Gem::Dependency.new("fixture"),nil)
act = Gem::Resolver::ActivationRequest.new(local,req)
p File.basename(act.download("direct")),File.basename(local.download(install_dir:"other"))
url = Gem::URI::File.build(path:File.expand_path("repo"))
remote = Gem::RemoteFetcher.new(:no_proxy)
copy = remote.download(spec,url,"copies")
p File.basename(copy),File.binread(copy) == archive
Gem::SpecFetcher.fetcher = Gem::SpecFetcher.new(Gem::SourceList.from([]))
p remote.download_to_cache(Gem::Dependency.new("missing"))
