# targets: Rinda::NotifyTemplateEntry#each Rinda::NotifyTemplateEntry#notify Rinda::NotifyTemplateEntry#pop Rinda::TemplateEntry#=== Rinda::TemplateEntry#make_tuple Rinda::TemplateEntry#match Rinda::TupleBag#delete Rinda::TupleBag#delete_unless_alive Rinda::TupleBag#find Rinda::TupleBag#find_all Rinda::TupleBag#find_all_template Rinda::TupleBag#has_expires? Rinda::TupleBag#push Rinda::TupleBag::TupleBin#add Rinda::TupleBag::TupleBin#delete Rinda::TupleBag::TupleBin#delete_if Rinda::TupleBag::TupleBin#each Rinda::TupleBag::TupleBin#empty? Rinda::TupleBag::TupleBin#find Rinda::TupleBag::TupleBin#find_all Rinda::TupleEntry#[] Rinda::TupleEntry#alive? Rinda::TupleEntry#cancel Rinda::TupleEntry#canceled? Rinda::TupleEntry#expired? Rinda::TupleEntry#expires Rinda::TupleEntry#expires= Rinda::TupleEntry#fetch Rinda::TupleEntry#make_expires Rinda::TupleEntry#make_tuple Rinda::TupleEntry#renew Rinda::TupleEntry#size Rinda::TupleEntry#value Rinda::TupleSpace#move Rinda::TupleSpace#notify Rinda::TupleSpace#read Rinda::TupleSpace#read_all Rinda::TupleSpace#take Rinda::TupleSpace#write Rinda::WaitTemplateEntry#cancel Rinda::WaitTemplateEntry#found Rinda::WaitTemplateEntry#read Rinda::WaitTemplateEntry#signal
require "rinda/tuplespace"
entry=Rinda::TupleEntry.new([:key,3])
p [entry.value,entry[0],entry.fetch(1),entry.size,entry.alive?,entry.expires==entry.make_expires(nil),entry.make_tuple([7]).value]
entry.renew(10)
entry.expires=Time.at(0)
p entry.expired?
entry.cancel
p [entry.canceled?,entry.alive?]
template=Rinda::TemplateEntry.new([:key,Integer])
valid=Rinda::TupleEntry.new([:key,7])
p [template.match(valid),template===entry,template.make_tuple(["z"]).value]
bin=Rinda::TupleBag::TupleBin.new
bin.add(valid)
bin.add(entry)
seen=[]
bin.each { |item| seen << item.value }
p [seen,bin.find(&:alive?).value,bin.find_all(&:alive?).size]
bin.delete_if(&:expired?)
bin.delete(valid)
p bin.empty?
bag=Rinda::TupleBag.new
bag.push(valid)
bag.push(entry)
p [!!bag.has_expires?,bag.find(template).value,bag.find_all(template).size,bag.delete_unless_alive.size]
bag.delete(valid)
bag.push(template)
p bag.find_all_template(valid).size
space=Rinda::TupleSpace.new
notice=space.notify("write",[:key,nil])
space.write([:key,10])
p [notice.pop,space.read([:key,nil],0),space.read_all([:key,nil])]
space.write([:key,11])
p [space.take([:key,11],0),space.move(nil,[:key,nil],0)]
notice.notify(["close"])
notice.each { |name,value| p [name,value] }
begin
  space.take([:missing],0)
rescue Rinda::RequestExpiredError => e
  p e.class
end
waiter=Rinda::WaitTemplateEntry.new(space,[:key,nil])
waiter.read([:key,5])
waiter.signal
p waiter.found
waiter.cancel
