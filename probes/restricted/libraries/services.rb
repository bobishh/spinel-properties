# targets: DRb::ExtServ#alive? DRb::ExtServ#front DRb::ExtServ#server DRb::ExtServ#stop_service DRb::ExtServManager#regist DRb::ExtServManager#register DRb::ExtServManager#service DRb::ExtServManager#unregist DRb::ExtServManager#unregister DRb::ExtServManager#uri DRb::ExtServManager#uri= DRb::ExtServManager.command DRb::ExtServManager.command=
require "drb/extserv"
require "drb/extservm"
class Registry < DRb::ExtServManager
  def invoke_thread
    nil
  end
  def invoke_service(name)
    raise "unexpected service launch"
  end
end
class LocalService < DRb::ExtServ
  def initialize(manager,service)
    mon_initialize
    @invoker=manager
    @name="fixture"
    @server=service
  end
end
class LocalProcess
  def uri
    "druby://example.invalid:1234"
  end
  def alive?
    true
  end
  def stop_service
    true
  end
end
Registry.command={}
p Registry.command
manager=Registry.new
manager.uri="local"
p manager.uri
service=LocalService.new(manager,LocalProcess.new)
manager.register("fixture",service)
manager.regist("alias",service)
p [manager.service("fixture")==service,service.alive?,service.server.uri,service.front.__drburi]
p manager.unregist("alias")==service
p manager.unregister("missing")
p [service.stop_service,service.alive?]
