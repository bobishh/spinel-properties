# targets: Bundler::OperationNotPermittedError#status_code Bundler::OperationNotSupportedError#status_code Bundler::PathError#status_code Bundler::PermissionError#status_code Bundler::PluginError#status_code Bundler::ProductionError#status_code Bundler::ReadOnlyFileSystemError#status_code Bundler::RemovedError#status_code Bundler::RubyVersionMismatch#status_code Bundler::SecurityError#status_code Bundler::SolveFailure#status_code Bundler::TemporaryResourceError#status_code
require "bundler/errors"
registry = Bundler::BundlerError.all_errors
[Bundler::OperationNotPermittedError,
 Bundler::OperationNotSupportedError,
 Bundler::PathError,
 Bundler::PermissionError,
 Bundler::PluginError,
 Bundler::ProductionError,
 Bundler::ReadOnlyFileSystemError,
 Bundler::RemovedError,
 Bundler::RubyVersionMismatch,
 Bundler::SecurityError,
 Bundler::SolveFailure,
 Bundler::TemporaryResourceError].each do |kind|
  value = kind.allocate.status_code
  p [kind, value, registry[kind] == value]
end
