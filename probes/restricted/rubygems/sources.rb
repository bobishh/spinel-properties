# targets: Gem::Package::IOSource#io Gem::Package::FileSource#path Gem::Package::FileSource#present? Gem::Package::FileSource#with_write_io Gem::Package::FileSource#start Gem::Package::FileSource#with_read_io Gem::Package::IOSource#path Gem::Package::IOSource#present? Gem::Package::IOSource#with_write_io Gem::Package::IOSource#start Gem::Package::IOSource#with_read_io Gem::Package::FormatError#path Gem::Package.new Gem::Package#copy_to Gem::Package#spec= Gem::Package#data_mode= Gem::Package#prog_mode= Gem::Package#dir_mode= Gem::Package#build_time= Gem::Package#security_policy= Gem::Package#spec Gem::Package#gem Gem::Package#data_mode Gem::Package#prog_mode Gem::Package#dir_mode Gem::Package#file_mode Gem::Package#build_time Gem::Package#security_policy Gem::Package#files Gem::Package#checksums Gem::Package#normalize_path Gem::Package#install_location Gem::Package#gzip_to
require "rubygems"
require "fileutils"
require "rubygems/package"
require "stringio"
k = Gem::Package
file = k::FileSource.new("fixture.gem")
mem = k::IOSource.new(StringIO.new)
p mem.io.size
[file,mem].each do |source|
  p source.path,source.present?
  source.with_write_io { |io| io.write("example fixture archive") }
  p source.start
  source.with_read_io { |io| p io.read }
end
p k::FormatError.new("invalid header",file).path
package = k.new(file)
package.copy_to("example.gem")
p File.binread("example.gem")
package.spec = Gem::Specification.new("sample","1")
package.data_mode = 0644
package.prog_mode = 0755
package.dir_mode = 0750
package.build_time = Time.at(123)
package.security_policy = nil
p package.spec.full_name,package.gem.path,package.data_mode,package.prog_mode,package.dir_mode,package.file_mode(0777),package.file_mode(0666)
p package.build_time.to_i,package.security_policy,package.files,package.checksums,package.normalize_path("docs/README")
p File.basename(package.install_location("lib/test.rb","."))
buf = StringIO.new
package.gzip_to(buf) { |io| io.write("text") }
p Zlib.gunzip(buf.string)
