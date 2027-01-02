# targets: Fiddle::CParser#parse_ctype Fiddle::CParser#parse_signature Fiddle::CParser#parse_struct_signature Fiddle::CStruct#each Fiddle::CStruct#each_pair Fiddle::CStruct#replace Fiddle::CStruct#to_h Fiddle::CStruct.entity_class Fiddle::CStruct.offsetof Fiddle::CStructBuilder.create Fiddle::CStructEntity.alignment Fiddle::CStructEntity.size Fiddle::CUnion.entity_class Fiddle::CUnion.offsetof Fiddle::CUnionEntity.size Fiddle::CompositeHandler#[] Fiddle::CompositeHandler#handlers Fiddle::CompositeHandler#sym Fiddle::Importer#[] Fiddle::Importer#bind Fiddle::Importer#bind_function Fiddle::Importer#create_value Fiddle::Importer#dlload Fiddle::Importer#extern Fiddle::Importer#handler Fiddle::Importer#import_function Fiddle::Importer#import_symbol Fiddle::Importer#import_value Fiddle::Importer#sizeof Fiddle::Importer#struct Fiddle::Importer#typealias Fiddle::Importer#union Fiddle::Importer#value Fiddle::PackInfo.align Fiddle::Packer#pack Fiddle::Packer#size Fiddle::Packer#unpack Fiddle::Packer.[] Fiddle::StructArray#[]= Fiddle::StructArray#to_ptr Fiddle::ValueUtil#signed_value Fiddle::ValueUtil#unsigned_value Fiddle::ValueUtil#wrap_arg Fiddle::ValueUtil#wrap_args
require "rubygems"
require "fiddle/import"
require "fiddle/pack"
module Layout
  extend Fiddle::Importer
end
Layout.dlload()
Layout.typealias("counter","int")
p [Layout.sizeof("counter"),Layout.handler.handlers,Layout["missing"]]
types,fields = Layout.parse_struct_signature(["char flag","int count"])
p [fields,types,Layout.parse_signature("int total(int, int)"),Layout.parse_ctype("unsigned int")]
record = Layout.struct(["char flag","counter count"])
overlay = Layout.union(["int id","float score"])
p [record.size,record.alignment,record.members,overlay.size,overlay.members]
p [Fiddle::CStruct.entity_class.name,Fiddle::CUnion.entity_class.name]
p [Fiddle::CStruct.offsetof("count",fields,types),Fiddle::CStruct.offsetof("unknown",fields,types),Fiddle::CUnion.offsetof("count",fields,types)]
p [Fiddle::CStructEntity.alignment(types),Fiddle::CStructEntity.size(types),Fiddle::CUnionEntity.size(types)]
p Fiddle::CStructBuilder.create(Fiddle::CStruct,types,fields).members
p [Fiddle::PackInfo.align(3,4),Fiddle::PackInfo.align(8,4)]
packer = Fiddle::Packer[*types]
bytes = packer.pack([1,123])
p [packer.size,bytes.bytes,packer.unpack([bytes])]
v = Object.new.extend(Fiddle::ValueUtil)
p [v.unsigned_value(-1,Fiddle::TYPE_CHAR),v.signed_value(255,Fiddle::TYPE_CHAR),v.wrap_arg(41,Fiddle::TYPE_INT),v.wrap_args([1,42],types,[])]
class Fields < Fiddle::CStruct
  def self.members = %w[name count]
  def initialize
    @values = {}
  end
  def [](key) = @values[key]
  def []=(key,value)
    @values[key]=value
  end
end
data = Fields.new
data.replace("name"=>"red","count"=>3) # outcome: double
values,pairs=[],[]
data.each { |v| values << v } # outcome: double
data.each_pair { |key,v| pairs << [key,v] } # outcome: double
p [values,pairs,data.to_h] # outcome: double
data.replace(nil)
p data.to_h
# A mutable binary string backs the array in place of native storage.
backing = "\0".b * 3
array = Fiddle::StructArray.new(backing,Fiddle::TYPE_CHAR,[0,0,0])
array[1] = 5 # outcome: double
p [array.to_ptr.bytes,array.to_a] # outcome: double
p [Layout.handler.sym("missing"),Layout.handler["missing"]]
begin
  Layout.import_symbol("missing") # outcome: dl_error
rescue Fiddle::DLError => e
  p e.message
end
begin
  Layout.import_function("missing",Fiddle::TYPE_INT,[]) # outcome: dl_error
rescue Fiddle::DLError => e
  p e.message
end
begin
  Layout.extern("int missing(int)") # outcome: dl_error
rescue Fiddle::DLError => e
  p e.message
end
begin
  Layout.bind("int scale(int)",:temp) { |n| n*2 } # outcome: runtime_error
rescue RuntimeError => e
  raise unless e.message.include?("unknown callback type")
  p e.message
end
begin
  Layout.bind_function("scale",Fiddle::TYPE_INT,[Fiddle::TYPE_INT],:unknown) { |n| n*2 } # outcome: runtime_error
rescue RuntimeError => e
  raise unless e.message.include?("unsupported call type")
  p e.message
end
# Exercise importer value initialization with a Ruby-only storage class.
module ScalarLayout
  extend Fiddle::Importer
  class Cell < Struct.new(:value)
    def self.malloc = new
  end
  def self.struct(signature)
    types,names = parse_struct_signature(signature)
    raise unless names == ["value"] && types == [Fiddle::TYPE_INT]
    Cell
  end
end
p ScalarLayout.create_value("int",7).value # outcome: double
p ScalarLayout.value("int").value # outcome: double
p ScalarLayout.import_value("int",42).value # outcome: double
