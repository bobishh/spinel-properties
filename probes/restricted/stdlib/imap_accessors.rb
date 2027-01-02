# targets: Net::IMAP::Config::AttrInheritance.attr_accessor Net::IMAP::Config::AttrTypeCoercion.attr_accessor Net::IMAP::Config::AttrVersionDefaults#attr_accessor Net::IMAP::Config::AttrVersionDefaults.compile_default! Net::IMAP::Config::AttrVersionDefaults.compile_version_defaults!
require "rubygems"
require "net/imap"

config = Net::IMAP::Config
config::AttrInheritance.attr_accessor(:open_timeout)
config::AttrTypeCoercion.attr_accessor(:open_timeout, type: Integer)
parent = config.new(open_timeout: "12")
child = parent.new
p [:inherited, child.inherited?(:open_timeout), child.open_timeout]
child.open_timeout = "4"
p [:override, child.open_timeout, parent.open_timeout]

defaults = config::AttrVersionDefaults
settings = Class.new.extend(defaults)
settings.attr_accessor(:sample)
instance = settings.new
instance.sample = 9
p [:sample, instance.sample]

begin
  defaults.compile_default!
  raise "unexpected recompilation"
rescue RuntimeError => error
  raise unless error.message == "Config.default already compiled"
  p [:default, error.class, config.default.frozen?]
end
begin
  defaults.compile_version_defaults!
  raise "unexpected recompilation"
rescue FrozenError => error
  p [:versions, error.class, defaults.version_defaults.frozen?]
end
