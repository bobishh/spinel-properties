# targets: Rake::FileList#sort_by! Rake::FileList#group_by Rake::FileList#map Rake::FileList#map! Rake::FileList#collect Rake::FileList#collect! Rake::FileList#each Rake::FileList#each_entry Rake::FileList#each_index Rake::FileList#each_with_index Rake::FileList#reverse_each Rake::FileList#each_cons Rake::FileList#each_slice Rake::FileList#combination
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sort_by!",x.sort_by! { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sort_by!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["group_by",x.group_by { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["group_by",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["map",x.map { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["map",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["map!",x.map! { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["map!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["collect",x.collect { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["collect",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["collect!",x.collect! { |v| v.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["collect!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each",x.each .to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_entry",x.each_entry .to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_entry",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_index",x.each_index .to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_index",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_with_index",x.each_with_index .to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_with_index",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reverse_each",x.reverse_each .to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reverse_each",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_cons",x.each_cons(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_cons",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_slice",x.each_slice(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_slice",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["combination",x.combination(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["combination",e.class]
end
