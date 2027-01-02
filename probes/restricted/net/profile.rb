# targets: Net::IMAP::StringPrep::Trace.stringprep_trace
require "net/imap"
require "net/imap/stringprep/trace"
p Net::IMAP::StringPrep::Trace.stringprep_trace("abc")
