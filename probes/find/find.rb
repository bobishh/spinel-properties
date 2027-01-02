# targets: Find.find Find.prune
require "find"
Dir.mkdir("root")
Dir.mkdir("root/skip")
File.write("root/skip/v","")
File.write("root/a","")
seen=[]
Find.find("root") do |path|
 Find.prune if path.end_with?("/skip")
 seen << path
end
p seen
