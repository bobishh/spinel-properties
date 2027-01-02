# targets: ObjectSpace.each_object ObjectSpace._id2ref ObjectSpace.count_objects
class FixtureObject; end
item = FixtureObject.new
p [:identity, ObjectSpace._id2ref(item.object_id).equal?(item), ObjectSpace.each_object(FixtureObject).to_a == [item]]
h = {}
p [:counts, ObjectSpace.count_objects(h).equal?(h), h.fetch(:TOTAL) > 0]
