# targets: RBS::Collection::Sources::Git#has? RBS::Collection::Sources::Git#install RBS::Collection::Sources::Git#manifest_of RBS::Collection::Sources::Git#versions
require "rbs"
require "rbs/cli"
require "tmpdir"
require "stringio"
require "yaml"
class LocalIndex < RBS::Collection::Sources::Git
  def initialize(root)
    super(name: "sample", remote: "fixture", revision: "a" * 40, repo_dir: "gems")
    @need_setup = false
    @git_dir = root
  end

  private

  # Return canned repository records in place of running any commands.
  def git(operation, *args)
    case operation
    when "ls-tree" then "gems/demo/2.0\0gems/demo/1.0\0"
    when "cat-file" then "dependencies: []\n"
    when "reset" then ""
    else raise "unknown operation"
    end
  end
end
Dir.mktmpdir do |dir|
  root = Pathname(dir)
  folder = root.join("gems/demo/1.0")
  folder.mkpath
  folder.join("demo.rbs").write("class Demo\nend\n")
  source = LocalIndex.new(root)
  p [source.versions("demo"), source.has?("demo", "1.0"), source.has?("other", nil),
     source.manifest_of("demo", "1.0")]
  dest = root.join("copy")
  out = StringIO.new
  2.times { source.install(dest: dest, name: "demo", version: "1.0", stdout: out) }
  p [dest.join("demo/1.0/demo.rbs").read, out.string.include?("Using")]
end
