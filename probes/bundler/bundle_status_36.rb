# targets: Bundler::ThreadCreationError#status_code Bundler::VirtualProtocolError#status_code Bundler::YamlSyntaxError#status_code
require "bundler/errors"
registry = Bundler::BundlerError.all_errors
[Bundler::ThreadCreationError,
 Bundler::VirtualProtocolError,
 Bundler::YamlSyntaxError].each do |kind|
  value = kind.allocate.status_code
  p [kind, value, registry[kind] == value]
end
