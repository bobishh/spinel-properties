# targets: Rake::FileList#sum Rake::FileList#to_set Rake::FileList#cycle Rake::FileList#lazy Rake::FileList#pack Rake::FileList#assoc Rake::FileList#rassoc Rake::FileList#delete Rake::FileList#include? Rake::FileList#member? Rake::FileList#index Rake::FileList#rindex Rake::FileList#excluded_from_list? Rake::FileList#slice
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sum",x.sum(""),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sum",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["to_set",x.to_set.to_a.sort,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["to_set",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["cycle",x.cycle(1).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["cycle",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["lazy",x.lazy.take(2).force,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["lazy",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["pack",x.pack("a*a*"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["pack",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["assoc",x.assoc("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["assoc",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["rassoc",x.rassoc("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["rassoc",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["delete",x.delete("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["delete",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["include?",x.include?("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["include?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["member?",x.member?("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["member?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["index",x.index("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["index",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["rindex",x.rindex("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["rindex",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["excluded_from_list?",x.excluded_from_list?("b"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["excluded_from_list?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["slice",x.slice(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["slice",e.class]
end
