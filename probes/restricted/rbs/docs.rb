# targets: RBS::Annotate::RDocAnnotator#annotate_alias RBS::Annotate::RDocAnnotator#annotate_attribute RBS::Annotate::RDocAnnotator#annotate_class RBS::Annotate::RDocAnnotator#annotate_constant RBS::Annotate::RDocAnnotator#annotate_decls RBS::Annotate::RDocAnnotator#annotate_file RBS::Annotate::RDocAnnotator#annotate_method RBS::Annotate::RDocAnnotator#annotations RBS::Annotate::RDocAnnotator#doc_for_alias RBS::Annotate::RDocAnnotator#doc_for_attribute RBS::Annotate::RDocAnnotator#doc_for_class RBS::Annotate::RDocAnnotator#doc_for_constant RBS::Annotate::RDocAnnotator#doc_for_method RBS::Annotate::RDocAnnotator#doc_for_method0 RBS::Annotate::RDocAnnotator#each_part RBS::Annotate::RDocAnnotator#include_arg_lists RBS::Annotate::RDocAnnotator#include_arg_lists= RBS::Annotate::RDocAnnotator#include_filename RBS::Annotate::RDocAnnotator#include_filename= RBS::Annotate::RDocAnnotator#join_docs RBS::Annotate::RDocAnnotator#replace_comment RBS::Annotate::RDocAnnotator#resolve_doc_source RBS::Annotate::RDocAnnotator#resolve_name RBS::Annotate::RDocAnnotator#source RBS::Annotate::RDocSource#class_docs RBS::Annotate::RDocSource#docs RBS::Annotate::RDocSource#extra_dirs RBS::Annotate::RDocSource#find_attribute RBS::Annotate::RDocSource#find_class RBS::Annotate::RDocSource#find_const RBS::Annotate::RDocSource#find_method RBS::Annotate::RDocSource#load RBS::Annotate::RDocSource#stores RBS::Annotate::RDocSource#with_gems_dir RBS::Annotate::RDocSource#with_gems_dir= RBS::Annotate::RDocSource#with_home_dir RBS::Annotate::RDocSource#with_home_dir= RBS::Annotate::RDocSource#with_site_dir RBS::Annotate::RDocSource#with_site_dir= RBS::Annotate::RDocSource#with_system_dir RBS::Annotate::RDocSource#with_system_dir= RBS::Sorter#path RBS::Sorter#run RBS::Sorter#sort_decl RBS::Sorter#stdout
require "rbs"
require "rbs/annotate"
require "rbs/sorter"
require "stringio"
s=RBS::Annotate::RDocSource.new
s.with_system_dir=s.with_home_dir=s.with_site_dir=s.with_gems_dir=false
p [s.with_system_dir,s.with_home_dir,s.with_site_dir,s.with_gems_dir,s.extra_dirs]
s.load
name=RBS::TypeName.parse("::Book")
p [s.stores,s.find_class(name),s.find_const(name),s.find_method(name,instance_method: :f),s.find_attribute(name,:title,singleton:false),s.class_docs(name),s.docs{[]}]
r=RBS::Annotate::RDocAnnotator.new(source:s)
r.include_arg_lists=false
r.include_filename=true
p [r.source==s,r.include_arg_lists,r.include_filename]
tester=r.annotations(RBS::Parser.parse_signature("class Empty\nend").last.first)
r.each_part([],tester:tester){raise}
p [r.resolve_doc_source(nil,tester:tester){"fallback"},r.doc_for_class(name,tester:tester),r.doc_for_constant(name,tester:tester)]
p [r.doc_for_method0(name,instance_method: :f,tester:tester),r.doc_for_method(name,instance_method: :f,tester:tester)]
p [r.doc_for_alias(name,name: :f,singleton:false,tester:tester),r.doc_for_attribute(name,:title,singleton:false,tester:tester)]
text="class Book\n  ID: Integer\n  attr_reader title: String\n  def f: () -> String\n  alias g f\nend\n"
decls=RBS::Parser.parse_signature(text).last
c=decls.first
const,attr,meth,als=c.members
r.annotate_decls(decls)
r.annotate_class(c,outer:[])
r.annotate_constant(const,outer:[])
r.annotate_alias(name,als)
r.annotate_method(name,meth)
r.annotate_attribute(name,attr)
r.replace_comment(meth,"sample")
p [r.resolve_name(c.name,outer:[]).to_s,r.join_docs(["a","b"]),meth.comment.string]
path=Pathname("book.rbs")
path.write(text)
r.annotate_file(path,preserve:true)
sorter=RBS::Sorter.new(path,stdout:StringIO.new)
p [sorter.path.to_s,sorter.stdout.string,sorter.sort_decl(c).class]
sorter.run
p path.read
