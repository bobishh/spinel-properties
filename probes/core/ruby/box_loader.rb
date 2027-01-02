# targets: Ruby::Box::Loader.load Ruby::Box::Loader.require Ruby::Box::Loader.require_relative
feature = File.expand_path("local_feature.rb")
File.write(feature, "$local_log << :loaded\n")
$local_log = []
p [:load, Ruby::Box::Loader.load(feature), Ruby::Box::Loader.load(feature), $local_log.length]
p [:once, Ruby::Box::Loader.require(feature), Ruby::Box::Loader.require(feature), $local_log.length]
p [:alias, Ruby::Box::Loader.require_relative(feature), $local_log.length]
File.unlink(feature)
begin
  Ruby::Box::Loader.load(feature)
rescue LoadError => e
  p [:absent, e.class]
end
