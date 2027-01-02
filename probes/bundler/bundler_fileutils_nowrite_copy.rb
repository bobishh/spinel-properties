# targets: Bundler::FileUtils::NoWrite.cp Bundler::FileUtils::NoWrite.copy Bundler::FileUtils::NoWrite.copy_file Bundler::FileUtils::NoWrite.copy_entry Bundler::FileUtils::NoWrite.cp_r Bundler::FileUtils::NoWrite.install Bundler::FileUtils::NoWrite.mv Bundler::FileUtils::NoWrite.move
require "bundler"
require "stringio"
u=Bundler::FileUtils::NoWrite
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
