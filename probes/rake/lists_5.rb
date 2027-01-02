# targets: Rake::FileList#find Rake::FileList#find_all Rake::FileList#find_index Rake::FileList#select Rake::FileList#select! Rake::FileList#rfind Rake::FileList#take_while Rake::FileList#drop_while Rake::FileList#partition Rake::FileList#filter_map Rake::FileList#min_by Rake::FileList#max_by Rake::FileList#minmax_by Rake::FileList#sort_by
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["find",x.find { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["find",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["find_all",x.find_all { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["find_all",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["find_index",x.find_index { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["find_index",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["select",x.select { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["select",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["select!",x.select! { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["select!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["rfind",x.rfind { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["rfind",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["take_while",x.take_while { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["take_while",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["drop_while",x.drop_while { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["drop_while",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["partition",x.partition { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["partition",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["filter_map",x.filter_map { |v| v == "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["filter_map",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["min_by",x.min_by { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["min_by",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["max_by",x.max_by { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["max_by",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["minmax_by",x.minmax_by { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["minmax_by",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sort_by",x.sort_by { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sort_by",e.class]
end
