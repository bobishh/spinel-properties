# targets: Gem.install
require "rubygems"
require "rubygems/dependency_installer"
require "tmpdir"

Dir.mktmpdir do |dir|
  Dir.chdir(dir) do
    begin
      Gem.install("absent-example", "1.0", domain: :local, install_dir: dir, document: [])
    rescue Gem::UnsatisfiableDependencyError => e
      p [e.class, e.message.include?("absent-example")]
    end
  end
end
