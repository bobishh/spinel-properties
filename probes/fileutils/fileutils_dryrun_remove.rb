# targets: FileUtils::DryRun.remove FileUtils::DryRun.remove_file FileUtils::DryRun.rm FileUtils::DryRun.rm_f FileUtils::DryRun.safe_unlink FileUtils::DryRun.rmdir FileUtils::DryRun.remove_dir FileUtils::DryRun.remove_entry FileUtils::DryRun.remove_entry_secure FileUtils::DryRun.rm_r FileUtils::DryRun.rm_rf FileUtils::DryRun.rmtree
require "fileutils"
require "stringio"
u=FileUtils::DryRun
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
