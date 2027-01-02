# targets: ObjectSpace.internal_class_of ObjectSpace.internal_super_of ObjectSpace.memsize_of ObjectSpace.memsize_of_all ObjectSpace.reachable_objects_from
require "objspace"
class LocalObject; end
item = LocalObject.new
holder = [item]
p [:shape, ObjectSpace.internal_class_of(item), ObjectSpace.internal_super_of(LocalObject)]
p [:memory, ObjectSpace.memsize_of(item) > 0, ObjectSpace.memsize_of(nil), ObjectSpace.memsize_of_all(LocalObject) >= ObjectSpace.memsize_of(item)]
p [:reachable, ObjectSpace.reachable_objects_from(holder).include?(item), ObjectSpace.reachable_objects_from(nil)]
