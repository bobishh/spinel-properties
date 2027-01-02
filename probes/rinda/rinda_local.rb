# targets: Rinda::TupleSpaceProxy#notify Rinda::TupleSpaceProxy#read Rinda::TupleSpaceProxy#read_all Rinda::TupleSpaceProxy#write
require "rinda/rinda"
class LocalTuples
  def write(tuple, sec)
    @tuple = tuple
    [:write, tuple, sec]
  end
  def read(template, sec)
    [template.match(@tuple), sec]
  end
  def read_all(template)
    template.match(@tuple) ? [@tuple] : []
  end
  def notify(event, template, sec)
    [event, template.value, sec]
  end
end
proxy = Rinda::TupleSpaceProxy.new(LocalTuples.new)
template = Rinda::Template.new([:item, nil])
p [:write, proxy.write([:item, 3], 0)]
p [:read, proxy.read(template, 1), proxy.read_all(template), proxy.read_all(Rinda::Template.new([]))]
p [:notify, proxy.notify("write", template, 2)]
