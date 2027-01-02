# targets: Bundler::FileUtils::NoWrite.link Bundler::FileUtils::NoWrite.link_entry Bundler::FileUtils::NoWrite.ln Bundler::FileUtils::NoWrite.ln_s Bundler::FileUtils::NoWrite.symlink Bundler::FileUtils::NoWrite.ln_sf Bundler::FileUtils::NoWrite.ln_sr Bundler::FileUtils::NoWrite.cp_lr
require "bundler"
require "stringio"
u=Bundler::FileUtils::NoWrite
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
