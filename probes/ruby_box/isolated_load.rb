# targets: Ruby::Box#eval Ruby::Box#inspect Ruby::Box#load Ruby::Box#load_path Ruby::Box#require Ruby::Box#require_relative
box=Ruby::Box.new
p [:box,box.inspect.include?("Ruby::Box"),box.load_path.class,box.load_path.equal?($LOAD_PATH)]
feature=File.expand_path("widget.rb")
File.open(feature,"wx"){|f| f.write("$probe_count = ($probe_count || 0) + 1\n") }
p [:load,box.load(feature),box.load(feature),box.eval("$probe_count")]
p [:require,box.require(feature),box.require(feature),box.require_relative(feature)]
p [:values,box.eval("$probe_count"),defined?($probe_count)]
begin
  box.require_relative(feature+".missing")
rescue LoadError => error
  p [:missing,error.class]
end
