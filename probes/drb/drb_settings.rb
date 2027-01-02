# targets: DRb.config DRb.mutex DRb.primary_server DRb.current_server DRb.here? DRb.fetch_server DRb.thread DRb::DRbServer.make_config DRb::DRbServer.verbose DRb::DRbServer.verbose=
require "drb"
p [:inactive, DRb.primary_server, DRb.thread, DRb.here?("local"), DRb.fetch_server("local"), DRb.mutex.class]
begin
  DRb.current_server
rescue DRb::DRbServerNotFound => e
  p [:missing, e.class]
end
DRb::DRbServer.verbose = false
p [:config, DRb.config[:verbose], DRb::DRbServer.verbose, DRb::DRbServer.make_config(argc_limit: 4)[:argc_limit]]
