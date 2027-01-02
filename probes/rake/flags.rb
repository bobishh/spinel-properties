# targets: Rake::FileUtilsExt#nowrite Rake::FileUtilsExt#verbose Rake::FileUtilsExt#when_writing Rake::FileUtilsExt#rake_check_options Rake::FileUtilsExt#rake_output_message Rake::FileUtilsExt.nowrite_flag Rake::FileUtilsExt.nowrite_flag= Rake::FileUtilsExt.verbose_flag Rake::FileUtilsExt.verbose_flag= FileUtils#split_all FileUtils#safe_ln
require "rake"
k=Rake::FileUtilsExt
k.nowrite_flag=false
k.verbose_flag=false
x=Object.new.extend(k)
p [k.verbose_flag,k.nowrite_flag,x.verbose,x.nowrite]
x.when_writing("test") {p :enabled}
x.rake_output_message("message")
x.rake_check_options({:quiet=>false},:quiet)
File.write("a","content")
x.safe_ln("a","b")
p [x.split_all("a/b"),File.read("b")]
