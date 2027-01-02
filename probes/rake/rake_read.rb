# targets: Rake::FileUtilsExt#cd Rake::FileUtilsExt#chdir
require "rake"
require "stringio"
Rake::FileUtilsExt.verbose_flag=false; u=Object.new.extend(Rake::FileUtilsExt)
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
p [u.cd("box"){ File.exist?("x") },u.chdir("box"){ File.exist?("x") }]
