# targets: Bundler::FileUtils::NoWrite.pwd Bundler::FileUtils::NoWrite.getwd Bundler::FileUtils::NoWrite.cd Bundler::FileUtils::NoWrite.chdir Bundler::FileUtils::NoWrite.identical? Bundler::FileUtils::NoWrite.cmp Bundler::FileUtils::NoWrite.compare_file Bundler::FileUtils::NoWrite.uptodate? Bundler::FileUtils::NoWrite.compare_stream Bundler::FileUtils::NoWrite.copy_stream
require "bundler"
require "stringio"
u=Bundler::FileUtils::NoWrite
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
