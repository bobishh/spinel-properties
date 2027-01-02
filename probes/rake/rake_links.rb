# targets: Rake::FileUtilsExt#link Rake::FileUtilsExt#ln Rake::FileUtilsExt#ln_s Rake::FileUtilsExt#symlink Rake::FileUtilsExt#ln_sf Rake::FileUtilsExt#ln_sr Rake::FileUtilsExt#cp_lr
require "rake"
require "stringio"
Rake::FileUtilsExt.verbose_flag=false; u=Object.new.extend(Rake::FileUtilsExt)
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.link("x","a")
u.ln("x","c")
u.ln_s("x","d")
u.symlink("x","e")
u.ln_sf("x","y")
u.ln_sr("x","f")
u.cp_lr("box","tree")
p Dir.children(".").sort.map { |f| [f, File.symlink?(f)] }
