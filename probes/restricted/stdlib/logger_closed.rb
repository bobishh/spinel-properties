# targets: Syslog.alert Syslog.close Syslog.crit Syslog.debug Syslog.emerg Syslog.err Syslog.info Syslog.log Syslog.mask Syslog.mask= Syslog.notice Syslog.open Syslog.open! Syslog.reopen Syslog.warning
require "syslog"
# CRuby rejects non-string identities before openlog. All remaining
# operations check the closed state before touching the logging service.
def observed(label)
  raise "logger active" if Syslog.opened?
  p [label, yield]
rescue RuntimeError, TypeError => e
  p [label, e.class, Syslog.opened?]
end
raise "logger active" if Syslog.opened?
observed(:open) { Syslog.open(:invalid_identity) }
raise "logger active" if Syslog.opened?
observed(:open_bang) { Syslog.open!(:invalid_identity) }
observed(:reopen) { Syslog.reopen(:invalid_identity) }
observed(:close) { Syslog.close }
observed(:mask) { Syslog.mask }
observed(:set_mask) { Syslog.mask = 0 }
observed(:log) { Syslog.log(Syslog::LOG_DEBUG, "fixture") }
observed(:emerg) { Syslog.emerg("fixture") }
observed(:alert) { Syslog.alert("fixture") }
observed(:crit) { Syslog.crit("fixture") }
observed(:err) { Syslog.err("fixture") }
observed(:warning) { Syslog.warning("fixture") }
observed(:notice) { Syslog.notice("fixture") }
observed(:info) { Syslog.info("fixture") }
observed(:debug) { Syslog.debug("fixture") }
