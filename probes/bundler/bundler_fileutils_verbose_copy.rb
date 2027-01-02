# targets: Bundler::FileUtils::Verbose.cp Bundler::FileUtils::Verbose.copy Bundler::FileUtils::Verbose.copy_file Bundler::FileUtils::Verbose.copy_entry Bundler::FileUtils::Verbose.cp_r Bundler::FileUtils::Verbose.install Bundler::FileUtils::Verbose.mv Bundler::FileUtils::Verbose.move
require "bundler"
require "stringio"
u=Bundler::FileUtils::Verbose
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.cp("x","a")
u.copy("x","b")
u.copy_file("x","c")
u.copy_entry("x","d")
u.cp_r("box","tree")
original=$stdout
log=StringIO.new
begin
  $stdout=log
  u.install("x","tool",mode:0600)
ensure
  $stdout=original
end
puts log.string.gsub(Dir.pwd,".")
u.mv("y","moved")
u.move("other","moved2")
p Dir.children(".").sort
