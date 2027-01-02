# targets: Bundler::FileUtils::DryRun.pwd Bundler::FileUtils::DryRun.getwd Bundler::FileUtils::DryRun.cd Bundler::FileUtils::DryRun.chdir Bundler::FileUtils::DryRun.identical? Bundler::FileUtils::DryRun.cmp Bundler::FileUtils::DryRun.compare_file Bundler::FileUtils::DryRun.uptodate? Bundler::FileUtils::DryRun.compare_stream Bundler::FileUtils::DryRun.copy_stream
require "bundler"
require "stringio"
u=Bundler::FileUtils::DryRun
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
