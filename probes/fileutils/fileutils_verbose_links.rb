# targets: FileUtils::Verbose.link FileUtils::Verbose.link_entry FileUtils::Verbose.ln FileUtils::Verbose.ln_s FileUtils::Verbose.symlink FileUtils::Verbose.ln_sf FileUtils::Verbose.ln_sr FileUtils::Verbose.cp_lr
require "fileutils"
require "stringio"
u=FileUtils::Verbose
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
