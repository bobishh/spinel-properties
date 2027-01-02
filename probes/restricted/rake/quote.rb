# targets: Rake::FileList#quote
require "rubygems"
require "mkmf"
require "rake"
p Rake::FileList["lib/a b", "bin/run"].quote
p Rake::FileList.new.quote
