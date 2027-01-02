# targets: Gem::SpecificationRecord.dirs_from Gem::SpecificationRecord.from_path Gem::SpecificationRecord#all Gem::SpecificationRecord#all= Gem::SpecificationRecord#all_names Gem::SpecificationRecord#add_spec Gem::SpecificationRecord#remove_spec Gem::SpecificationRecord#each Gem::SpecificationRecord#find_by_path Gem::SpecificationRecord#find_active_stub_by_path Gem::SpecificationRecord#find_unloaded_by_path Gem::SpecificationRecord#find_inactive_by_path Gem::SpecificationRecord#latest_specs Gem::SpecificationRecord#latest_spec_for Gem::SpecificationRecord#stubs Gem::SpecificationRecord#stubs_for Gem::Specification._latest_specs Gem::Specification._resort!
require "rubygems"
k = Gem::SpecificationRecord
p [:dirs, k.dirs_from(["one","two"])]
r = k.from_path("fixture")
r.all = []
p [:absent, r.find_by_path("x"), r.find_active_stub_by_path("x"), r.find_unloaded_by_path("x"), r.find_inactive_by_path("x")]
a = Gem::Specification.new("demo","1.0")
b = Gem::Specification.new("demo","2.a")
c = Gem::Specification.new("other","1")
items = [a,c,b]
Gem::Specification._resort!(items)
r.all = items
p [:all, r.all_names, r.all.size, r.stubs.size, r.stubs_for("demo").map(&:full_name), r.stubs_for("missing").size]
p [:versions, Gem::Specification._latest_specs(items).map(&:full_name), r.latest_specs(false).map(&:full_name), r.latest_spec_for("demo").full_name]
res = []
r.each { |s| res << s.full_name }
r.remove_spec(c)
p [:remove, res, r.all_names]
r.add_spec(c)
r.add_spec(c)
p [:add, r.all_names]
