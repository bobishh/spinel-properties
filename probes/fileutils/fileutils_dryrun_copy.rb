# targets: FileUtils::DryRun.cp FileUtils::DryRun.copy FileUtils::DryRun.copy_file FileUtils::DryRun.copy_entry FileUtils::DryRun.cp_r FileUtils::DryRun.install FileUtils::DryRun.mv FileUtils::DryRun.move
require "fileutils"
require "stringio"
u=FileUtils::DryRun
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
u.install("x","tool",mode:0600)
u.mv("y","moved")
u.move("other","moved2")
p Dir.children(".").sort
