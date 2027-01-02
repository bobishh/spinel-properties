# targets: PStore#[] PStore#[]= PStore#abort PStore#commit PStore#delete PStore#fetch PStore#key? PStore#keys PStore#path PStore#root? PStore#roots PStore#transaction PStore#ultra_safe PStore#ultra_safe=
require "pstore"
db=PStore.new("owned.pstore")
db.ultra_safe=true
p [db.path,db.ultra_safe]
db.transaction { db[:n]=false; db[:x]=1; db.commit; db[:x]=2 }
db.transaction {db.delete(:n);db.abort}
db.transaction(true) { p [db.keys,db.roots,db.key?(:n),db.root?(:x),db[:n],db.fetch(:x),db.fetch(:missing,:empty)] }
begin
 db[:n]
rescue PStore::Error => e
 p e.class
end
