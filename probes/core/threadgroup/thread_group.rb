# targets: ThreadGroup#add ThreadGroup#enclose ThreadGroup#enclosed? ThreadGroup#list
g = ThreadGroup.new
p [:initial, g.enclosed?, g.list.empty?]
worker = Thread.new do
  me = Thread.current
  p [:move, g.add(me).equal?(g), g.list.include?(me), me.group.equal?(g)]
  p [:sealed, g.enclose.equal?(g), g.enclosed?]
  begin
    ThreadGroup.new.add(me)
  rescue ThreadError => e
    p [:blocked, e.class, me.group.equal?(g)]
  end
end
worker.join
p [:done, g.list.empty?]
