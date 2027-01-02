# targets: Bundler::PermissionError#permission_type Bundler::PermissionError#parent_folder Bundler::PermissionError#action Bundler::PermissionError#message Bundler::TemporaryResourceError#message Bundler::NoSpaceOnDeviceError#message Bundler::VirtualProtocolError#message Bundler::OperationNotSupportedError#message Bundler::ReadOnlyFileSystemError#message Bundler::OperationNotPermittedError#message Bundler::InsecureInstallPathError#message
require "bundler/errors"
[:write, :read, :create, :exec, :other].each do |op|
  e = Bundler::PermissionError.new("demo/file", op)
  p [op, e.parent_folder, e.action, e.permission_type, e.message.include?("demo/file")]
end
[Bundler::TemporaryResourceError, Bundler::NoSpaceOnDeviceError, Bundler::OperationNotSupportedError, Bundler::ReadOnlyFileSystemError, Bundler::OperationNotPermittedError].each do |k|
  p [k, k.new("demo/file", :read).message]
end
p [:other, Bundler::VirtualProtocolError.new.message, Bundler::InsecureInstallPathError.new("demo","path/demo").message.include?("path/demo")]
