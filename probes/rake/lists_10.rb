# targets: Rake::FileList#insert Rake::FileList#join Rake::FileList#ext Rake::FileList#pathmap Rake::FileList#[] Rake::FileList#[]= Rake::FileList#import Rake::FileList#* Rake::FileList#<< Rake::FileList#& Rake::FileList#+ Rake::FileList#- Rake::FileList#<=> Rake::FileList#==
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["insert",x.insert(1,"x"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["insert",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["join",x.join(":"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["join",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["ext",x.ext(".rb"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["ext",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["pathmap",x.pathmap("%n"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["pathmap",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["[]",x.[](1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["[]",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["[]=",x.[]=(0,"q"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["[]=",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["import",x.import(["e"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["import",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["*",x.*(2),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["*",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["<<",x.<<("d"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["<<",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["&",x.&(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["&",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["+",x.+(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["+",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["-",x.-(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["-",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["<=>",x.<=>(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["<=>",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["==",x.==(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["==",e.class]
end
