# targets: FileUtils::DryRun.pwd FileUtils::DryRun.getwd FileUtils::DryRun.cd FileUtils::DryRun.chdir FileUtils::DryRun.identical? FileUtils::DryRun.cmp FileUtils::DryRun.compare_file FileUtils::DryRun.uptodate? FileUtils::DryRun.compare_stream FileUtils::DryRun.copy_stream
require "fileutils"
require "stringio"
u=FileUtils::DryRun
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
