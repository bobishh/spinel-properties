# targets: Rake::FileList#concat Rake::FileList#kind_of? Rake::FileList#is_a? Rake::FileList#sub Rake::FileList#sub! Rake::FileList#gsub Rake::FileList#gsub! Rake::FileList#grep Rake::FileList#grep_v Rake::FileList#fetch_values Rake::FileList#values_at Rake::FileList#inject Rake::FileList#reduce Rake::FileList#bsearch
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["concat",x.concat(["b","z"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["concat",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["kind_of?",x.kind_of?(Array),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["kind_of?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["is_a?",x.is_a?(Array),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["is_a?",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sub",x.sub(/b/,"x"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sub",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sub!",x.sub!(/b/,"x"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sub!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["gsub",x.gsub(/b/,"x"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["gsub",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["gsub!",x.gsub!(/b/,"x"),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["gsub!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["grep",x.grep(/b/),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["grep",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["grep_v",x.grep_v(/b/),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["grep_v",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["fetch_values",x.fetch_values(0,2),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["fetch_values",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["values_at",x.values_at(0,2),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["values_at",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["inject",x.inject("") { |s,v| s + v },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["inject",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reduce",x.reduce("") { |s,v| s + v },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reduce",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["bsearch",x.bsearch { |x| x >= "b" },x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["bsearch",e.class]
end
