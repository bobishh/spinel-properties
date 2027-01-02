# targets: Rake::FileList.[] Rake::FileList.glob Rake::FileList#egrep Rake::FileList#to_h Rake::FileList#transpose
require "rake"
File.write("words.txt","ok\nnot\nok\n")
list=Rake::FileList["*.txt"]
p [list.to_a,Rake::FileList.glob("*.txt")]
list.egrep(/^ok/) { |path,line,text| p [path,line,text] }
pairs=Rake::FileList.new
pairs.replace([["x","1"],["y","2"]])
p [pairs.transpose,pairs.to_h]
