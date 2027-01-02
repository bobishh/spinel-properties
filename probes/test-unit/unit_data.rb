# targets: Test::Unit::Data.included Test::Unit::Data::ClassMethods#data Test::Unit::Data::ClassMethods#load_data Test::Unit::Data::ClassMethods::Loader#load Test::Unit::Data::ClassMethods::Loader#load_csv Test::Unit::Data::ClassMethods::Loader#load_tsv
require "test/unit/testcase"
class DataFixture < Test::Unit::TestCase; end
c = DataFixture
Test::Unit::Data.included(c)
c.data("explicit", 0)
File.write("rows.csv", "label,name,age\none,a,2\n")
File.write("rows.tsv", "label\tname\tage\ntwo\tb\t3\n")
c.load_data("rows.csv")
loader = Test::Unit::Data::ClassMethods::Loader.new(c)
loader.load_csv("rows.csv")
loader.load_tsv("rows.tsv")
loader.load("rows.tsv")
rows = []
c.current_attribute(:data)[:value].each { |label,v| rows << [label,v] }
p [:rows,rows]
begin
  loader.load("absent.bad")
rescue ArgumentError => e
  p [:format, e.class]
end
