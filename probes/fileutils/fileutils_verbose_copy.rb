# targets: FileUtils::Verbose.cp FileUtils::Verbose.copy FileUtils::Verbose.copy_file FileUtils::Verbose.copy_entry FileUtils::Verbose.cp_r FileUtils::Verbose.install FileUtils::Verbose.mv FileUtils::Verbose.move
require "fileutils"
require "stringio"
u=FileUtils::Verbose
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.cp("x","a")
u.copy("x","b")
u.copy_file("x","c")
u.copy_entry("x","d")
u.cp_r("box","tree")
original=$stdout
log=StringIO.new
begin
  $stdout=log
  u.install("x","tool",mode:0600)
ensure
  $stdout=original
end
puts log.string.gsub(Dir.pwd,".")
u.mv("y","moved")
u.move("other","moved2")
p Dir.children(".").sort
