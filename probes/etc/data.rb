# targets: Etc::Group#gid Etc::Group#gid= Etc::Group#mem Etc::Group#mem= Etc::Group#name Etc::Group#name= Etc::Group#passwd Etc::Group#passwd= Etc::Group.[] Etc::Group.inspect Etc::Group.keyword_init? Etc::Group.members Etc::Group.new Etc::Passwd#change Etc::Passwd#change= Etc::Passwd#dir Etc::Passwd#dir= Etc::Passwd#expire Etc::Passwd#expire= Etc::Passwd#gecos Etc::Passwd#gecos= Etc::Passwd#gid Etc::Passwd#gid= Etc::Passwd#name Etc::Passwd#name= Etc::Passwd#passwd Etc::Passwd#passwd= Etc::Passwd#shell Etc::Passwd#shell= Etc::Passwd#uclass Etc::Passwd#uclass= Etc::Passwd#uid Etc::Passwd#uid= Etc::Passwd.[] Etc::Passwd.inspect Etc::Passwd.keyword_init? Etc::Passwd.members Etc::Passwd.new
require "etc"
[Etc::Group,Etc::Passwd].each do |klass|
  p [klass.inspect,klass.members,klass.keyword_init?,klass[].class]
end
g=Etc::Group.new
g.name="bookclub"
g.gid=7
g.passwd=""
g.mem=["a","b"]
p [g.name,g.gid,g.passwd,g.mem]
x=Etc::Passwd.new
x.name="sample"
x.dir="."
x.gecos="example"
x.uid=1
x.gid=2
x.passwd=""
x.shell="shell"
x.change=0
x.expire=4
x.uclass="test"
p [x.name,x.dir,x.gecos,x.uid,x.gid,x.passwd,x.shell,x.change,x.expire,x.uclass]
