# targets: Dir.tmpdir Dir::Tmpname.tmpdir Pathname.mktmpdir
require "tmpdir"
require "pathname"
ENV["TMPDIR"]=Dir.pwd
p [:locations,Dir.tmpdir == Dir.pwd,Dir::Tmpname.tmpdir == Dir.pwd]
dir=Pathname.mktmpdir do |path|
  p [path.class,path.parent == Pathname.pwd,path.directory?,!path.basename.to_s.empty?]
  path
end
p [:cleaned,dir.exist?]
