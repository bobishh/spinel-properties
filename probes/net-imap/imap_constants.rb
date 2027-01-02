# targets: Net::IMAP.SequenceSet Net::IMAP.config Net::IMAP.debug Net::IMAP.debug= Net::IMAP.default_imap_port Net::IMAP.default_imaps_port Net::IMAP.default_port Net::IMAP.default_ssl_port Net::IMAP.default_tls_port
require "net/imap"
k = Net::IMAP
p [:ports, k.default_imap_port, k.default_imaps_port, k.default_port, k.default_ssl_port, k.default_tls_port]
k.debug = false
p [:config, k.debug, k.config.class]
p [:sequence, k.SequenceSet([3,1,2,2]).to_s]
