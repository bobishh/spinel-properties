# targets: RBS::Collection::Sources::Stdlib#versions RBS::Collection::Sources::Stdlib#has? RBS::Collection::Sources::Stdlib#to_lockfile RBS::Collection::Sources::Stdlib#manifest_of RBS::Collection::Sources::Stdlib#install RBS::Collection::Sources::Rubygems#versions RBS::Collection::Sources::Rubygems#has? RBS::Collection::Sources::Rubygems#to_lockfile RBS::Collection::Sources::Rubygems#manifest_of RBS::Collection::Sources::Rubygems#install RBS::Collection::Sources::Git#name RBS::Collection::Sources::Git#remote RBS::Collection::Sources::Git#repo_dir RBS::Collection::Sources::Git#revision RBS::Collection::Sources::Git#resolved_revision RBS::Collection::Sources::Git#to_lockfile RBS::Collection::Sources::Git#write_metadata RBS::Collection::Sources::Git#load_metadata RBS::Collection::Sources::Git#metadata_content
require "rbs"
require "tmpdir"
require "stringio"
require "yaml"
sources = RBS::Collection::Sources
Dir.mktmpdir("source-") do |dir|
  root = Pathname(dir)
  [[sources::Stdlib.instance,"logger"],[sources::Rubygems.instance,"rbs"]].each do |s,name|
    version = s.versions(name).first
    p [:source,name,s.has?(name,version).class,s.has?("nonexistent-demo",nil).class,s.to_lockfile]
    p [:manifest,s.manifest_of(name,version)&.keys]
    output = StringIO.new
    s.install(dest: root,name: name,version: version,stdout: output)
    p [:bundled,output.string.start_with?("Using #{name}:")]
  end
  git = sources::Git.new(name: "docs",remote: "fixture",repo_dir: "sigs",revision: "a"*40)
  p [:pinned,git.name,git.remote,git.repo_dir,git.revision==git.resolved_revision,git.to_lockfile.keys]
  git.write_metadata(dir: root,name: "demo",version: "1.0")
  p [:roundtrip,git.load_metadata(dir: root)==git.metadata_content(name: "demo",version: "1.0")]
end
