# targets: ObjectSpace.count_imemo_objects ObjectSpace.count_nodes ObjectSpace.count_objects_size ObjectSpace.count_symbols ObjectSpace.count_tdata_objects
require "objspace"
a = {}
p [:groups, ObjectSpace.count_imemo_objects.class, ObjectSpace.count_nodes.class, ObjectSpace.count_symbols.class, ObjectSpace.count_tdata_objects.class]
p [:size, ObjectSpace.count_objects_size(a).equal?(a), a.fetch(:TOTAL) > 0]
begin
  ObjectSpace.count_symbols([])
rescue TypeError => e
  p [:wrong, e.class]
end
