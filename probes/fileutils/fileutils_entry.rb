# targets: FileUtils::Entry_#blockdev? FileUtils::Entry_#chardev? FileUtils::Entry_#chmod FileUtils::Entry_#copy FileUtils::Entry_#copy_file FileUtils::Entry_#copy_metadata FileUtils::Entry_#dereference? FileUtils::Entry_#directory? FileUtils::Entry_#door? FileUtils::Entry_#entries FileUtils::Entry_#exist? FileUtils::Entry_#file? FileUtils::Entry_#inspect FileUtils::Entry_#link FileUtils::Entry_#lstat FileUtils::Entry_#lstat! FileUtils::Entry_#path FileUtils::Entry_#pipe? FileUtils::Entry_#postorder_traverse FileUtils::Entry_#prefix FileUtils::Entry_#preorder_traverse FileUtils::Entry_#rel FileUtils::Entry_#remove FileUtils::Entry_#remove_dir1 FileUtils::Entry_#remove_file FileUtils::Entry_#socket? FileUtils::Entry_#stat FileUtils::Entry_#stat! FileUtils::Entry_#symlink? FileUtils::Entry_#traverse FileUtils::Entry_#wrap_traverse
require "fileutils"
k=FileUtils::Entry_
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
