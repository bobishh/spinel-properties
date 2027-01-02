# targets: Gem::Resolv::DNS#fetch_resource Gem::Resolv::DNS#each_resource Gem::Resolv::DNS#getresource Gem::Resolv::DNS#getresources Gem::Resolv::DNS#each_address Gem::Resolv::DNS#each_name Gem::Resolv::DNS#getaddress Gem::Resolv::DNS#getaddresses Gem::Resolv::DNS#getname Gem::Resolv::DNS#getnames
require "rubygems"
require "rubygems/vendor/resolv/lib/resolv"
class FixtureDNS < Gem::Resolv::DNS
  class Replies
    def sender(msg,candidate,host,port)
      [msg,candidate]
    end
    def request(query,timeout)
      message,name = query
      type = message.question.first.last
      message.qr = 1
      if type == Gem::Resolv::DNS::Resource::IN::PTR
        message.add_answer(name,60,type.new(Gem::Resolv::DNS::Name.create("example.invalid.")))
      elsif name.to_s == "example.invalid"
        message.add_answer(name,60,type.new("192.0.2.4"))
      else
        message.rcode = Gem::Resolv::DNS::RCode::NXDomain
      end
      [Gem::Resolv::DNS::Message.decode(message.encode),name]
    end
    def close
    end
  end
  def make_udp_requester
    Replies.new
  end
end
dns = FixtureDNS.new({nameserver:["192.0.2.1"],search:[],use_ipv6:false})
name = "example.invalid."
ip = "192.0.2.4"
type = Gem::Resolv::DNS::Resource::IN::A
dns.fetch_resource(name,type) { |reply,question| p reply.answer.size,question.to_s }
dns.each_resource(name,type) { |item| p item.address.to_s,item.ttl }
p dns.getresource(name,type).address.to_s,dns.getresources(name,type).size
dns.each_address(name) { |address| p address.to_s }
dns.each_name(ip) { |n| p n.to_s }
p dns.getaddress(name).to_s,dns.getaddresses(name).map(&:to_s),dns.getname(ip).to_s,dns.getnames(ip).map(&:to_s)
p dns.getaddresses("absent.invalid.")
dns.close
