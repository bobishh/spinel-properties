# targets: Bundler::FileUtils.cp Bundler::FileUtils.copy Bundler::FileUtils.copy_file Bundler::FileUtils.copy_entry Bundler::FileUtils.cp_r Bundler::FileUtils.install Bundler::FileUtils.mv Bundler::FileUtils.move
require "bundler"
require "stringio"
u=Bundler::FileUtils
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
