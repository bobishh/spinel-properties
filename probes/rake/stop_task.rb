# targets: Rake::Application#exit_because_of_exception
require "rake"
application=Rake::Application.new
begin
  application.exit_because_of_exception(RuntimeError.new("sample"))
rescue SystemExit => e
  p [e.status,e.success?]
end
