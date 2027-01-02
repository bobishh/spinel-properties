# targets: Rake::FileList#bsearch_index Rake::FileList#push Rake::FileList#append Rake::FileList#prepend Rake::FileList#unshift Rake::FileList#add Rake::FileList#include Rake::FileList#exclude Rake::FileList#slice_before Rake::FileList#slice_after Rake::FileList#chunk Rake::FileList#chunk_while Rake::FileList#slice_when Rake::FileList#fill
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["bsearch_index",x.bsearch_index { |x| x >= "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["bsearch_index",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["push",x.push("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["push",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["append",x.append("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["append",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["prepend",x.prepend("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["prepend",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["unshift",x.unshift("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["unshift",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["add",x.add("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["add",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["include",x.include("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["include",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["exclude",x.exclude("z"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["exclude",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["slice_before",x.slice_before { |v| v=="b" }.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["slice_before",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["slice_after",x.slice_after { |v| v=="b" }.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["slice_after",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["chunk",x.chunk { |v| v=="b" }.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["chunk",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["chunk_while",x.chunk_while { |x,y| x==y }.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["chunk_while",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["slice_when",x.slice_when { |x,y| x==y }.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["slice_when",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["fill",x.fill("z",1,1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["fill",e.class]
end
