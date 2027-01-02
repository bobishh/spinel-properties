# targets: Rake::FileList#|
require "rake"
x=Rake::FileList.new("a","b","b","c")
begin
  p ["|",x.|(["a","c"]),x.to_a]
rescue ArgumentError,TypeError,IndexError,KeyError => e
  p ["|",e.class]
end
