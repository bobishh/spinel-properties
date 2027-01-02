# targets: Rinda::RingFinger#broadcast_list Rinda::RingFinger#broadcast_list= Rinda::RingFinger#each Rinda::RingFinger#multicast_hops Rinda::RingFinger#multicast_hops= Rinda::RingFinger#multicast_interface Rinda::RingFinger#multicast_interface= Rinda::RingFinger#port Rinda::RingFinger#port= Rinda::RingFinger#primary Rinda::RingFinger#primary= Rinda::RingFinger#to_a Rinda::RingFinger.finger Rinda::RingFinger.primary Rinda::RingFinger.to_a Rinda::RingProvider#provide Rinda::RingServer::Renewer#renew Rinda::RingServer::Renewer#renew=
require "rinda/ring"
renewer=Rinda::RingServer::Renewer.new
p renewer.renew
renewer.renew=false
p renewer.renew
finger=Rinda::RingFinger.new([])
finger.broadcast_list=[]
finger.multicast_hops=2
finger.multicast_interface=1
finger.port=5000
p [finger.port,finger.broadcast_list,finger.multicast_interface,finger.multicast_hops]
local=Object.new
def local.write(tuple,renewer)
  tuple
end
finger.primary=local
finger.each { |item| p item==local }
p [finger.to_a,finger.primary==local]
Rinda::RingFinger.class_variable_set(:@@finger,finger)
p [Rinda::RingFinger.finger==finger,Rinda::RingFinger.primary==local,Rinda::RingFinger.to_a]
p Rinda::RingProvider.new(:demo,123,"sample").provide
