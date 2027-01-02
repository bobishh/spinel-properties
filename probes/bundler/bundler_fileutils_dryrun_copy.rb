# targets: Bundler::FileUtils::DryRun.cp Bundler::FileUtils::DryRun.copy Bundler::FileUtils::DryRun.copy_file Bundler::FileUtils::DryRun.copy_entry Bundler::FileUtils::DryRun.cp_r Bundler::FileUtils::DryRun.install Bundler::FileUtils::DryRun.mv Bundler::FileUtils::DryRun.move
require "bundler"
require "stringio"
u=Bundler::FileUtils::DryRun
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
