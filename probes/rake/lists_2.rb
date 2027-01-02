# targets: Rake::FileList#clear Rake::FileList#sort! Rake::FileList#reverse! Rake::FileList#rotate! Rake::FileList#pop Rake::FileList#shift Rake::FileList#flatten Rake::FileList#flatten! Rake::FileList#resolve Rake::FileList#existing Rake::FileList#existing! Rake::FileList#clear_exclude Rake::FileList#shuffle Rake::FileList#sample
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["clear",x.clear,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["clear",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sort!",x.sort!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sort!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["reverse!",x.reverse!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["reverse!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["rotate!",x.rotate!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["rotate!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["pop",x.pop,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["pop",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["shift",x.shift,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["shift",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["flatten",x.flatten,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["flatten",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["flatten!",x.flatten!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["flatten!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["resolve",x.resolve,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["resolve",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["existing",x.existing,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["existing",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["existing!",x.existing!,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["existing!",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["clear_exclude",x.clear_exclude,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["clear_exclude",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["shuffle",x.shuffle.sort,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["shuffle",e.class]
end
x=Rake::FileList.new("a","b","b","c")
begin
  p ["sample",x.sample(4).sort,x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["sample",e.class]
end
