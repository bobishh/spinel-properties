# targets: DRb::DRbUNIXSocket.temp_server
require "drb/unix"
require "tmpdir"
def UNIXServer.new(path)
  [File.dirname(path)==Dir.tmpdir, File.directory?(path+".lock")]
end
p DRb::DRbUNIXSocket.temp_server
