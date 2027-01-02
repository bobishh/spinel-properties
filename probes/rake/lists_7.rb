# targets: Rake::FileList#permutation Rake::FileList#repeated_permutation Rake::FileList#repeated_combination Rake::FileList#each_with_object Rake::FileList#zip Rake::FileList#product Rake::FileList#chain Rake::FileList#flat_map Rake::FileList#collect_concat Rake::FileList#intersection Rake::FileList#union Rake::FileList#difference Rake::FileList#intersect? Rake::FileList#replace
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["permutation",x.permutation(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["permutation",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["repeated_permutation",x.repeated_permutation(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["repeated_permutation",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["repeated_combination",x.repeated_combination(2).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["repeated_combination",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["each_with_object",x.each_with_object([]) { |x,ary| ary << x.upcase },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["each_with_object",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["zip",x.zip(["b","z"]).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["zip",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["product",x.product(["b","z"]).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["product",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["chain",x.chain(["b","z"]).to_a,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["chain",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["flat_map",x.flat_map { |v| [v,v] },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["flat_map",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["collect_concat",x.collect_concat { |v| [v,v] },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["collect_concat",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["intersection",x.intersection(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["intersection",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["union",x.union(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["union",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["difference",x.difference(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["difference",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["intersect?",x.intersect?(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["intersect?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["replace",x.replace(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["replace",e.class]
end
