# targets: Rake::FileList#reverse Rake::FileList#rotate Rake::FileList#sort Rake::FileList#shuffle! Rake::FileList#compact Rake::FileList#compact! Rake::FileList#uniq Rake::FileList#uniq! Rake::FileList#deconstruct Rake::FileList#to_s Rake::FileList#to_a Rake::FileList#to_ary Rake::FileList#inspect Rake::FileList#tally
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reverse",x.reverse,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reverse",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["rotate",x.rotate,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["rotate",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sort",x.sort,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sort",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["shuffle!",x.shuffle!.sort,x.to_a.sort]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["shuffle!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["compact",x.compact,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["compact",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["compact!",x.compact!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["compact!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["uniq",x.uniq,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["uniq",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["uniq!",x.uniq!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["uniq!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["deconstruct",x.deconstruct,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["deconstruct",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["to_s",x.to_s,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["to_s",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["to_a",x.to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["to_a",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["to_ary",x.to_ary,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["to_ary",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["inspect",x.inspect,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["inspect",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["tally",x.tally,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["tally",e.class]
end
