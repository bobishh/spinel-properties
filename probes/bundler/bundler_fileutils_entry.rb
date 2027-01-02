# targets: Bundler::FileUtils::Entry_#blockdev? Bundler::FileUtils::Entry_#chardev? Bundler::FileUtils::Entry_#chmod Bundler::FileUtils::Entry_#copy Bundler::FileUtils::Entry_#copy_file Bundler::FileUtils::Entry_#copy_metadata Bundler::FileUtils::Entry_#dereference? Bundler::FileUtils::Entry_#directory? Bundler::FileUtils::Entry_#door? Bundler::FileUtils::Entry_#entries Bundler::FileUtils::Entry_#exist? Bundler::FileUtils::Entry_#file? Bundler::FileUtils::Entry_#inspect Bundler::FileUtils::Entry_#link Bundler::FileUtils::Entry_#lstat Bundler::FileUtils::Entry_#lstat! Bundler::FileUtils::Entry_#path Bundler::FileUtils::Entry_#pipe? Bundler::FileUtils::Entry_#postorder_traverse Bundler::FileUtils::Entry_#prefix Bundler::FileUtils::Entry_#preorder_traverse Bundler::FileUtils::Entry_#rel Bundler::FileUtils::Entry_#remove Bundler::FileUtils::Entry_#remove_dir1 Bundler::FileUtils::Entry_#remove_file Bundler::FileUtils::Entry_#socket? Bundler::FileUtils::Entry_#stat Bundler::FileUtils::Entry_#stat! Bundler::FileUtils::Entry_#symlink? Bundler::FileUtils::Entry_#traverse Bundler::FileUtils::Entry_#wrap_traverse
require "bundler"
k=Bundler::FileUtils::Entry_
Dir.mkdir("d")
File.write("d/x","text")
e=k.new("d","x")
p [e.file?,e.directory?,e.exist?,e.blockdev?,e.chardev?,e.door?,e.pipe?,e.socket?,e.symlink?,e.dereference?]
p [e.path,e.prefix,e.rel,e.inspect.include?("x"),e.stat.size,e.stat!.size,e.lstat.size,e.lstat!.size]
a=k.new("d")
p a.entries.map(&:path)
seen=[]
a.preorder_traverse{|node|seen << [:pre,node.path]}
a.postorder_traverse{|node|seen << [:post,node.path]}
a.traverse{|node|seen << [:node,node.path]}
a.wrap_traverse(->(node){seen << [:enter,node.path]},->(node){seen << [:leave,node.path]})
p seen
e.copy("a")
e.copy_file("b")
e.copy_metadata("b")
e.link("c")
e.chmod(0600)
p [File.read("a"),File.read("b"),File.identical?("c","d/x")]
k.new("a").remove_file
k.new("b").remove
Dir.mkdir("empty")
k.new("empty").remove_dir1
p Dir.children(".").sort
