# targets: Bundler::FileUtils.remove Bundler::FileUtils.remove_file Bundler::FileUtils.rm Bundler::FileUtils.rm_f Bundler::FileUtils.safe_unlink Bundler::FileUtils.rmdir Bundler::FileUtils.remove_dir Bundler::FileUtils.remove_entry Bundler::FileUtils.remove_entry_secure Bundler::FileUtils.rm_r Bundler::FileUtils.rm_rf Bundler::FileUtils.rmtree
require "bundler"
require "stringio"
u=Bundler::FileUtils
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
%w[a b c d e].each { |n| File.write(n, "") }
%w[t1 t2 t3 t4 t5 t6].each { |n| Dir.mkdir(n) }
u.remove("a")
u.remove_file("b")
u.rm("c")
u.rm_f("d")
u.safe_unlink("e")
u.rmdir("t1")
u.remove_dir("t2")
u.remove_entry("t3")
u.remove_entry_secure("t4")
u.rm_r("t5")
u.rm_rf("t6")
u.rmtree("box")
p Dir.children(".").sort
