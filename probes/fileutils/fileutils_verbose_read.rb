# targets: FileUtils::Verbose.pwd FileUtils::Verbose.getwd FileUtils::Verbose.cd FileUtils::Verbose.chdir FileUtils::Verbose.identical? FileUtils::Verbose.cmp FileUtils::Verbose.compare_file FileUtils::Verbose.uptodate? FileUtils::Verbose.compare_stream FileUtils::Verbose.copy_stream
require "fileutils"
require "stringio"
u=FileUtils::Verbose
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
