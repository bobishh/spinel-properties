# targets: Rake::FileUtilsExt#cp Rake::FileUtilsExt#copy Rake::FileUtilsExt#cp_r Rake::FileUtilsExt#install Rake::FileUtilsExt#mv Rake::FileUtilsExt#move
require "rake"
require "stringio"
Rake::FileUtilsExt.verbose_flag=false; u=Object.new.extend(Rake::FileUtilsExt)
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.cp("x","a")
u.copy("x","b")
u.cp_r("box","tree")
u.install("x","tool",mode:0600)
u.mv("y","moved")
u.move("other","moved2")
p Dir.children(".").sort
