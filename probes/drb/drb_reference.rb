# targets: DRb::DRbIdConv#to_id DRb::DRbIdConv#to_obj DRb::DRbObjectSpace#to_id DRb::DRbObjectSpace#to_obj
require "drb"
[DRb::DRbObjectSpace.new, DRb::DRbIdConv.new].each do |store|
  obj = ["local"]
  other = obj.dup
  id = store.to_id(obj)
  p [:local, id == store.to_id(obj), id == store.to_id(other), store.to_obj(id).equal?(obj)]
end
