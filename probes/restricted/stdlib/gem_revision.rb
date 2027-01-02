# targets: Gem::Source::Git#rev_parse Gem::Util.popen
require "rubygems"
require "rubygems/source"
require "tmpdir"
# A missing command from the process adapter. Never run a Git executable.
def IO.popen(command)
  p command
  raise Errno::ENOENT, "fixture"
end
Dir.mktmpdir do |root|
  source = Gem::Source::Git.new("example", "file:///sample", "main")
  source.define_singleton_method(:repo_cache_dir) { root }
  ENV["git"] = "absent-fixture"
  begin
    Gem::Util.popen("absent-fixture", "sample")
  rescue Errno::ENOENT => e
    p e.class
  end
  begin
    source.rev_parse
  rescue Errno::ENOENT => e
    p e.class
  end
end
