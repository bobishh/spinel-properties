# targets: Bundler::GemspecError#status_code Bundler::GenericSystemCallError#status_code Bundler::GitError#status_code Bundler::HTTPError#status_code Bundler::IncorrectLockfileDependencies#status_code Bundler::InsecureInstallPathError#status_code Bundler::InstallError#status_code Bundler::InstallHookError#status_code Bundler::InvalidArgumentError#status_code Bundler::InvalidOption#status_code Bundler::LockfileError#status_code Bundler::NoSpaceOnDeviceError#status_code
require "bundler/errors"
registry = Bundler::BundlerError.all_errors
[Bundler::GemspecError,
 Bundler::GenericSystemCallError,
 Bundler::GitError,
 Bundler::HTTPError,
 Bundler::IncorrectLockfileDependencies,
 Bundler::InsecureInstallPathError,
 Bundler::InstallError,
 Bundler::InstallHookError,
 Bundler::InvalidArgumentError,
 Bundler::InvalidOption,
 Bundler::LockfileError,
 Bundler::NoSpaceOnDeviceError].each do |kind|
  value = kind.allocate.status_code
  p [kind, value, registry[kind] == value]
end
