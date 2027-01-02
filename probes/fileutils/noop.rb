# targets: FileUtils::Entry_#chown
require "fileutils"
e=FileUtils::Entry_.new("absent")
begin
 e.chown(nil,nil)
rescue Errno::ENOENT => error
 p [error.class,e.exist?]
end
