# targets: Gem::Package::Old#verify Gem::Package::Old#spec Gem::Package::Old#contents Gem::Package::Old#skip_ruby Gem::Package::Old#read_until_dashes Gem::Package::Old#file_list Gem::Package::Old#extract_files Gem::Package#load_spec Gem::Package#read_checksums
require "rubygems"
require "rubygems/package"
require "rubygems/package/old"
require "stringio"
require "zlib"
Gem.load_yaml
spec = Gem::Specification.new("example","1")
metadata = spec.to_yaml
header = "- path: lib/example.rb\n  mode: 420\n  size: 4\n"
body = [Zlib.deflate("demo")].pack("m")
archive = "MD5SUM = nil\n__END__\n#{metadata}---\n#{header}---\n#{body}---\n"
pkg = Gem::Package.new(StringIO.new(archive))
p pkg.class.name,pkg.verify,pkg.spec.full_name,pkg.contents
input = StringIO.new(archive)
pkg.skip_ruby(input)
lines = []
pkg.read_until_dashes(input) { |line| lines << line }
p lines.join == metadata,pkg.file_list(input)
Dir.mkdir("unpacked")
pkg.extract_files("unpacked")
p File.read("unpacked/lib/example.rb")
tar = StringIO.new
Gem::Package::TarWriter.new(tar) do |writer|
  writer.add_file_simple("metadata",0644,metadata.bytesize) { |io| io.write(metadata) }
end
tar.rewind
newpkg = Gem::Package.new(tar)
reader = Gem::Package::TarReader.new(tar)
reader.seek("metadata") { |entry| newpkg.load_spec(entry) }
p newpkg.spec.full_name
reader.rewind
p newpkg.read_checksums(reader)
