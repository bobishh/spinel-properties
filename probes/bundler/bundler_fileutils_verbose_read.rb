# targets: Bundler::FileUtils::Verbose.pwd Bundler::FileUtils::Verbose.getwd Bundler::FileUtils::Verbose.cd Bundler::FileUtils::Verbose.chdir Bundler::FileUtils::Verbose.identical? Bundler::FileUtils::Verbose.cmp Bundler::FileUtils::Verbose.compare_file Bundler::FileUtils::Verbose.uptodate? Bundler::FileUtils::Verbose.compare_stream Bundler::FileUtils::Verbose.copy_stream
require "bundler"
require "stringio"
u=Bundler::FileUtils::Verbose
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
p [u.pwd==Dir.pwd,u.getwd==Dir.pwd]
p [u.cd("box"){ File.exist?("x") },u.chdir("box"){ File.exist?("x") }]
p [u.identical?("x","y"),u.cmp("x","x"),u.compare_file("x","y"),u.uptodate?("missing",["x"])]
p u.compare_stream(StringIO.new("x"),StringIO.new("y"))
a=StringIO.new(+"")
u.copy_stream(StringIO.new("abc"),a)
p a.string
