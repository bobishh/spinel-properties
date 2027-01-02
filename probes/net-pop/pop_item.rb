# targets: Net::POPMail#deleted? Net::POPMail#inspect Net::POPMail#length Net::POPMail#number Net::POPMail#size Net::POPMail#uid= Net::POPMail#uidl Net::POPMail#unique_id
require "net/pop"
[0, 128].each do |length|
  m = Net::POPMail.new(1, length, nil, nil)
  m.uid = "local"
  p [:meta, m.inspect, m.number, m.size, m.length, m.unique_id, m.uidl, m.deleted?]
end
