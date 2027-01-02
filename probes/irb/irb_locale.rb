# targets: IRB::Locale#String IRB::Locale#each_localized_path IRB::Locale#each_sublocale IRB::Locale#encoding IRB::Locale#find IRB::Locale#format IRB::Locale#gets IRB::Locale#lang IRB::Locale#modifier IRB::Locale#print IRB::Locale#printf IRB::Locale#puts IRB::Locale#readline IRB::Locale#search_file IRB::Locale#territory
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
require "stringio"
l = IRB::Locale.new("pt_BR.UTF-8@latin")
p [l.lang, l.territory, l.modifier, l.encoding.name, l.String(:x), l.format("%02d", 3)]
l.print("A")
l.printf("%s\n", "B")
l.puts(23)
$stdin = StringIO.new("one\ntwo\n")
p [l.gets, l.readline, l.gets]
l.each_sublocale { |sub| p sub }
l.each_localized_path("data", "a") { |path| p path }
Dir.mkdir("lc")
File.write("lc/msg", "content")
p [l.search_file(["."], "", "msg"), l.find("msg", ["."])]
