# targets: Gem.open_file Gem.open_file_with_flock Gem.open_file_with_lock Gem.read_binary Gem.write_binary Gem::Util.glob_files_in_dir Gem::Util.traverse_parents Gem.ensure_subdirectories Gem.ensure_default_gem_subdirectories Gem.ensure_gem_subdirectories
require "rubygems"
ENV.replace("HOME" => Dir.pwd)
require "fileutils"
Gem.ensure_subdirectories("sample", nil, ["items", "more"])
Gem.ensure_default_gem_subdirectories("one")
Gem.ensure_gem_subdirectories("two")
p [:directories, Dir.children("sample").sort, Dir.children("one").sort, Dir.children("two").sort]
path = "sample/items/value.dat"
p [:bytes, Gem.write_binary(path, "a\0b"), Gem.read_binary(path).bytes]
Gem.open_file(path, "rb") { |io| p [:first, io.read(1)] }
Gem.open_file_with_lock(path) { |lock| p [:locked, lock.closed?, File.file?(path + ".lock")] }
p [:released, File.exist?(path + ".lock")]
Gem.open_file_with_flock("sample/fixed.lock") { |io| p [:lock, io.closed?, io.binmode?] }
p [:glob, Gem::Util.glob_files_in_dir("*.dat", "sample/items").map { |file| File.basename(file) }]
p [:parents, Gem::Util.traverse_parents("sample/items").take(2).map { |dir| File.basename(dir) }]
