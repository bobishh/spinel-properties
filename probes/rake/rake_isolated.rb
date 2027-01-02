# targets: Rake::Application#run Rake::Application#deprecate Rake::Application#system_dir Rake::ThreadHistoryDisplay#show Rake::FileUtilsExt#chown Rake::FileUtilsExt#chown_R Module#rake_extension
require "rake"
ENV["RAKE_SYSTEM"]="owned"
ENV["RAKEOPT"]=""
File.write("Rakefile","task(:default) {p :works}\n")
Rake.with_application do |a|
 a.run(["--silent","--no-search"])
 a.deprecate("old","new","sample:1")
 p a.system_dir
end
Rake::ThreadHistoryDisplay.new([]).show
u=Object.new.extend(Rake::FileUtilsExt)
u.nowrite(true) do
 p [u.chown(nil,nil,[]),u.chown_R(nil,nil,[])]
end
Module.new.rake_extension(:local_feature) {p :declared}
