# targets: Bundler::FileUtils::Verbose.link Bundler::FileUtils::Verbose.link_entry Bundler::FileUtils::Verbose.ln Bundler::FileUtils::Verbose.ln_s Bundler::FileUtils::Verbose.symlink Bundler::FileUtils::Verbose.ln_sf Bundler::FileUtils::Verbose.ln_sr Bundler::FileUtils::Verbose.cp_lr
require "bundler"
require "stringio"
u=Bundler::FileUtils::Verbose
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
