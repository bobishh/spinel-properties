# targets: FileUtils::DryRun.link FileUtils::DryRun.link_entry FileUtils::DryRun.ln FileUtils::DryRun.ln_s FileUtils::DryRun.symlink FileUtils::DryRun.ln_sf FileUtils::DryRun.ln_sr FileUtils::DryRun.cp_lr
require "fileutils"
require "stringio"
u=FileUtils::DryRun
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.link("x","a")
u.link_entry("x","b")
u.ln("x","c")
u.ln_s("x","d")
u.symlink("x","e")
u.ln_sf("x","y")
u.ln_sr("x","f")
u.cp_lr("box","tree")
p Dir.children(".").sort.map { |f| [f, File.symlink?(f)] }
