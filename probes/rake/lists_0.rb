# targets: Rake::FileList#empty? Rake::FileList#entries Rake::FileList#first Rake::FileList#last Rake::FileList#length Rake::FileList#size Rake::FileList#min Rake::FileList#max Rake::FileList#minmax Rake::FileList#none? Rake::FileList#any? Rake::FileList#all? Rake::FileList#one? Rake::FileList#count
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["empty?",x.empty?,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["empty?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["entries",x.entries,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["entries",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["first",x.first,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["first",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["last",x.last,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["last",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["length",x.length,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["length",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["size",x.size,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["size",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["min",x.min,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["min",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["max",x.max,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["max",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["minmax",x.minmax,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["minmax",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["none?",x.none?,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["none?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["any?",x.any?,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["any?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["all?",x.all?,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["all?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["one?",x.one?,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["one?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["count",x.count,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["count",e.class]
end
