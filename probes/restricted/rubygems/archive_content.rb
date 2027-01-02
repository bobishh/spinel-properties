# targets: Gem::Package#add_files Gem::Package::TarWriter#add_file_digest Gem::Package::DigestIO#write Gem::Package#open_tar_gz Gem::Package#extract_tar_gz Gem::Package#contents Gem::Package#extract_files Gem::Package::DigestIO.wrap Gem::Package::DigestIO#digests Gem::Package#build Gem::Package.build Gem::Package#verify Gem::Package.raw_spec
require "rubygems"
require "rubygems/package"
require "stringio"
require "zlib"
require "fileutils"
IO::NULL = File.expand_path("remaining-data")
Gem.load_yaml
spec = Gem::Specification.new("paper", "1")
spec.files = ["paper.rb"]
File.write("paper.rb", "sample")
pkg = Gem::Package.new("fixture.tar")
pkg.spec = spec
tar = StringIO.new
Gem::Package::TarWriter.new(tar) do |writer|
  pkg.add_files(writer)
  p writer.add_file_digest("empty", 0644, []) { |io| io.write("test") }
end
data = Zlib.gzip(tar.string)
pkg.open_tar_gz(StringIO.new(data)) { |reader| p reader.map(&:full_name) }
Dir.mkdir("target")
pkg.extract_tar_gz(StringIO.new(data), "target", "*.rb")
p Dir.children("target"), File.read("target/paper.rb")
File.open("fixture.tar", "wb") do |output|
  Gem::Package::TarWriter.new(output) do |writer|
    writer.add_file_simple("data.tar.gz", 0644, data.bytesize) { |io| io.write(data) }
  end
end
p pkg.contents
pkg.extract_files("other")
p File.read("other/empty")
out = StringIO.new
p Gem::Package::DigestIO.wrap(out, {}) { |stream| p stream.digests, stream.write("example") }
p out.string
begin
  pkg.build(true, true) # outcome ArgumentError
rescue ArgumentError => error
  p error.message
end
begin
  Gem::Package.build(spec, true, true) # outcome ArgumentError
rescue ArgumentError => error
  p error.message
end
File.binwrite("empty.gem", "\0" * 1024)
begin
  Gem::Package.new("empty.gem").verify # outcome Gem::Package::FormatError
rescue Gem::Package::FormatError => error
  p error.message
end
begin
  Gem::Package.raw_spec("empty.gem") # outcome Gem::Package::FormatError
rescue Gem::Package::FormatError => error
  p error.message
end
