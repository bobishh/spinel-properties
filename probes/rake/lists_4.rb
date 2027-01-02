# targets: Rake::FileList#at Rake::FileList#fetch Rake::FileList#dig Rake::FileList#delete_at Rake::FileList#drop Rake::FileList#take Rake::FileList#slice! Rake::FileList#delete_if Rake::FileList#keep_if Rake::FileList#detect Rake::FileList#filter Rake::FileList#filter! Rake::FileList#reject Rake::FileList#reject!
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["at",x.at(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["at",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["fetch",x.fetch(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["fetch",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["dig",x.dig(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["dig",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["delete_at",x.delete_at(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["delete_at",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["drop",x.drop(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["drop",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["take",x.take(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["take",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["slice!",x.slice!(1),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["slice!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["delete_if",x.delete_if { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["delete_if",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["keep_if",x.keep_if { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["keep_if",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["detect",x.detect { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["detect",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["filter",x.filter { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["filter",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["filter!",x.filter! { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["filter!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reject",x.reject { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reject",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reject!",x.reject! { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reject!",e.class]
end
