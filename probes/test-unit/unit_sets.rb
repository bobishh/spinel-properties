# targets: Test::Unit::DataSets#<< Test::Unit::DataSets#== Test::Unit::DataSets#add Test::Unit::DataSets#each Test::Unit::DataSets#eql? Test::Unit::DataSets#hash Test::Unit::DataSets#have_keep? Test::Unit::DataSets#keep
require "test/unit/data-sets"
a = Test::Unit::DataSets.new
b = Test::Unit::DataSets.new
p [:empty, a == b, a.eql?(b), a.hash == b.hash, a.have_keep?]
a.add({"first"=>false}, keep: true)
a << {"second"=>nil}
rows = []
a.each { |name,v| rows << [name,v] }
saved = []
a.keep.each { |name,v| saved << [name,v] }
p [:copy, a == b, a.have_keep?, rows, saved]
