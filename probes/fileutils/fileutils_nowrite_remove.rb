# targets: FileUtils::NoWrite.remove FileUtils::NoWrite.remove_file FileUtils::NoWrite.rm FileUtils::NoWrite.rm_f FileUtils::NoWrite.safe_unlink FileUtils::NoWrite.rmdir FileUtils::NoWrite.remove_dir FileUtils::NoWrite.remove_entry FileUtils::NoWrite.remove_entry_secure FileUtils::NoWrite.rm_r FileUtils::NoWrite.rm_rf FileUtils::NoWrite.rmtree
require "fileutils"
require "stringio"
u=FileUtils::NoWrite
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
