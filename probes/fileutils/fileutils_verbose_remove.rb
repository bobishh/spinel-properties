# targets: FileUtils::Verbose.remove FileUtils::Verbose.remove_file FileUtils::Verbose.rm FileUtils::Verbose.rm_f FileUtils::Verbose.safe_unlink FileUtils::Verbose.rmdir FileUtils::Verbose.remove_dir FileUtils::Verbose.remove_entry FileUtils::Verbose.remove_entry_secure FileUtils::Verbose.rm_r FileUtils::Verbose.rm_rf FileUtils::Verbose.rmtree
require "fileutils"
require "stringio"
u=FileUtils::Verbose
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
