# targets: Class#subclasses Class.allocate
class SubRoot; end
class SubOne < SubRoot; end
class SubTwo < SubRoot; end
class SubLeaf < SubOne; end
p [:direct, SubRoot.subclasses.map(&:name).sort, SubLeaf.subclasses]
c = Class.allocate
p [:uninitialized, c.class, c.name]
begin
  c.new
rescue TypeError => e
  p [:missing, e.class]
end
