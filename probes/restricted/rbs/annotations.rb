# targets: RBS::Annotate::Annotations#copy_annotation RBS::Annotate::Annotations#items RBS::Annotate::Annotations#skip? RBS::Annotate::Annotations#skip_all? RBS::Annotate::Annotations#test_path RBS::Annotate::Annotations#test_path_string RBS::Annotate::Annotations.parse RBS::Annotate::Annotations::Copy#== RBS::Annotate::Annotations::Copy#annotation RBS::Annotate::Annotations::Copy#eql? RBS::Annotate::Annotations::Copy#hash RBS::Annotate::Annotations::Copy#method_name RBS::Annotate::Annotations::Copy#partition RBS::Annotate::Annotations::Copy#singleton? RBS::Annotate::Annotations::Copy#source RBS::Annotate::Annotations::Copy#type_name RBS::Annotate::Annotations::Skip#== RBS::Annotate::Annotations::Skip#annotation RBS::Annotate::Annotations::Skip#eql? RBS::Annotate::Annotations::Skip#hash RBS::Annotate::Annotations::Skip#skip_children RBS::Annotate::Annotations::Source#== RBS::Annotate::Annotations::Source#annotation RBS::Annotate::Annotations::Source#eql? RBS::Annotate::Annotations::Source#hash RBS::Annotate::Annotations::Source#include_source RBS::Annotate::Annotations::Source#skip_source RBS::Annotate::Formatter#<< RBS::Annotate::Formatter#buffer RBS::Annotate::Formatter#empty? RBS::Annotate::Formatter#format RBS::Annotate::Formatter#margin RBS::Annotate::Formatter.each_part RBS::Annotate::Formatter.translate
require "rbs"
require "rbs/annotate"
kind=RBS::Annotate::Annotations
all=["skip:all","source:from=lib","copy:Sample#read","copy:Sample.new","source:skip=test"].map do |text|
  item=kind.parse(RBS::AST::Annotation.new(string:"annotate:rdoc:"+text,location:nil))
  p [item.annotation.string,item==item.dup,item.eql?(item.dup),item.hash==item.dup.hash]
  item
end
skip,src,copy,factory=all
p [skip.skip_children,src.include_source,src.skip_source,copy.source,copy.type_name.to_s,copy.method_name,copy.singleton?,factory.partition.last]
a=kind.new(all)
p [a.items.size,a.skip?,a.skip_all?,a.copy_annotation.source,a.test_path("lib/sample.rb"),a.test_path_string("lib","test/file")]
f=RBS::Annotate::Formatter.new
p f.empty?
f << "hello"
f.margin(separator:"---")
f << "body"
p [f.buffer,f.format(newline_at_end:false)]
doc=RDoc::Markup::Document.new(RDoc::Markup::Paragraph.new("Text"))
doc.file="sample.rb"
RBS::Annotate::Formatter.each_part(doc){ |part| p part.file }
p RBS::Annotate::Formatter.translate(doc)
