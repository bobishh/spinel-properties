# targets: FileUtils::NoWrite.pwd FileUtils::NoWrite.getwd FileUtils::NoWrite.cd FileUtils::NoWrite.chdir FileUtils::NoWrite.identical? FileUtils::NoWrite.cmp FileUtils::NoWrite.compare_file FileUtils::NoWrite.uptodate? FileUtils::NoWrite.compare_stream FileUtils::NoWrite.copy_stream
require "fileutils"
require "stringio"
u=FileUtils::NoWrite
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
