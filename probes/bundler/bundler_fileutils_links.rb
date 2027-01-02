# targets: Bundler::FileUtils.link Bundler::FileUtils.link_entry Bundler::FileUtils.ln Bundler::FileUtils.ln_s Bundler::FileUtils.symlink Bundler::FileUtils.ln_sf Bundler::FileUtils.ln_sr Bundler::FileUtils.cp_lr
require "bundler"
require "stringio"
u=Bundler::FileUtils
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
