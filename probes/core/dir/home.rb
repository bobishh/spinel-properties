# targets: Dir.home
ENV["HOME"] = File.expand_path("home")
p [:home, Dir.home == ENV["HOME"], Dir.home(nil) == ENV["HOME"], Dir.home("") == ENV["HOME"]]
ENV["HOME"] = File.expand_path("other")
p [:changed, Dir.home == ENV["HOME"]]
begin
  Dir.home(42)
rescue TypeError => e
  p [:invalid, e.class]
end
