# targets: Gem.latest_rubygems_version Gem.latest_spec_for Gem.latest_version_for Gem::Source#dependency_resolver_set Gem::Source#download Gem::Source#fetch_spec Gem::Source#load_specs Gem::Source#update_cache? Gem::Source::Git#cache Gem::Source::Git#checkout Gem::Source::Git#dir_shortref Gem::Source::Git#git_command Gem::Source::Git#install_dir Gem::Source::Git#repo_cache_dir Gem::Source::Git#specs Gem::Source::Git#uri_hash Gem::Specification.outdated Gem::Specification.outdated_and_latest_version
require "rubygems"
require "rubygems/spec_fetcher"
require "rubygems/remote_fetcher"
require "rubygems/resolver"
require "tmpdir"
require "rubygems/safe_marshal"
require "rubygems/openssl"
require "zlib"
require "digest/sha1"

class FixtureCatalog
  def initialize(spec)
    @spec = spec
  end
  def search_for_dependency(dependency)
    matches = dependency.match?(@spec.name, @spec.version) ? [[@spec.name_tuple, :local]] : []
    [matches, []]
  end
  def spec_for_dependency(dependency)
    matches = dependency.match?(@spec.name, @spec.version) ? [[@spec, :local]] : []
    [matches, []]
  end
  def fetch_path(uri)
    raise "unexpected scheme" unless uri.scheme == "file"
    Zlib::Deflate.deflate(Marshal.dump(@spec))
  end
  def cache_update_path(uri, file, update)
    raise "unexpected scheme" unless uri.scheme == "file"
    Marshal.dump([[@spec.name, @spec.version, @spec.platform]])
  end
  def download(spec, source, directory)
    [spec.name, source, directory]
  end
end

def release(version)
  Gem::Specification.new do |spec|
    spec.name = "rubygems-update"
    spec.version = version
    spec.summary = "Sample catalog"
    spec.authors = ["Fixture"]
  end
end

Dir.mktmpdir do |root|
  spec = release("3.2.1")
  catalog = FixtureCatalog.new(spec)
  Gem::SpecFetcher.fetcher = catalog
  Gem::RemoteFetcher.instance_variable_set(:@fetcher, catalog)
  Gem.load_yaml
  Gem::Specification.all = [release("3.0.0")]
  p [Gem.latest_rubygems_version.to_s, Gem.latest_version_for("missing"),
     Gem.latest_spec_for(spec.name).name, Gem::Specification.outdated]
  p Gem::Specification.outdated_and_latest_version.map { |local, version| [local.name, version.to_s] }
  Gem.paths.instance_variable_set(:@spec_cache_dir, root)
  source = Gem::Source.new("file:///fixture/")
  p [source.dependency_resolver_set(true).prerelease, source.update_cache?,
     source.load_specs(:latest).map(&:name), source.fetch_spec(spec.name_tuple).full_name,
     source.download(spec, "cache")]

  repo = Gem::Source::Git.new("sample", "https://fixture.invalid/sample", "head")
  repo.root_dir = root
  repo.remote = false
  p [repo.git_command, repo.uri_hash.size, File.basename(repo.repo_cache_dir),
     repo.cache, repo.checkout, repo.install_dir, repo.specs]
  def repo.rev_parse
    "0123456789abcdef" * 2
  end
  p repo.dir_shortref
end
