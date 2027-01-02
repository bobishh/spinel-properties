# targets: Gem::Package#add_metadata Gem::Package#add_contents Gem::Package#add_checksums
require "rubygems"
require "rubygems/package"
require "stringio"
require "zlib"
Gem.load_yaml
class EntryCollector
  attr_reader :entries
  def initialize
    @entries = {}
  end
  def add_file_signed(name, mode, signer)
    raise if signer
    stream = StringIO.new
    yield stream
    @entries[name] = Zlib.gunzip(stream.string)
    {}
  end
end
spec = Gem::Specification.new("paper", "1")
spec.files = ["paper.rb"]
File.write("paper.rb", "example")
pkg = Gem::Package.new("sample.gem")
pkg.spec = spec
entries = EntryCollector.new
pkg.add_metadata(entries)
pkg.add_contents(entries)
pkg.add_checksums(entries)
p entries.entries.keys
p entries.entries["metadata.gz"].include?("paper"), entries.entries["checksums.yaml.gz"].include?("{}")
reader = Gem::Package::TarReader.new(StringIO.new(entries.entries["data.tar.gz"]))
reader.each { |entry| p entry.full_name, entry.read }
