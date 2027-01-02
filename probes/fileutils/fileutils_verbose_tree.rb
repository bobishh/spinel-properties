# targets: FileUtils::Verbose.mkdir FileUtils::Verbose.makedirs FileUtils::Verbose.mkdir_p FileUtils::Verbose.mkpath FileUtils::Verbose.touch FileUtils::Verbose.chmod FileUtils::Verbose.chmod_R
require "fileutils"
require "stringio"
u=FileUtils::Verbose
Dir.mkdir("box")
File.write("box/inner","v")
File.write("x","left")
File.write("y","right")
File.write("other","z")
u.mkdir("one")
u.makedirs("two/inner")
u.mkdir_p("three/inner")
u.mkpath("four/inner")
u.touch("touched")
u.chmod(0600,"x")
u.chmod_R(0700,"box")
p [Dir.glob("*/inner").sort,File.exist?("one"),File.exist?("touched"),File.stat("x").mode & 0777]
