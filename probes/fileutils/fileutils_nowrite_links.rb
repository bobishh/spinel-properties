# targets: FileUtils::NoWrite.link FileUtils::NoWrite.link_entry FileUtils::NoWrite.ln FileUtils::NoWrite.ln_s FileUtils::NoWrite.symlink FileUtils::NoWrite.ln_sf FileUtils::NoWrite.ln_sr FileUtils::NoWrite.cp_lr
require "fileutils"
require "stringio"
u=FileUtils::NoWrite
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
