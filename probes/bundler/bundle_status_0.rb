# targets: Bundler::APIResponseInvalidDependenciesError#status_code Bundler::APIResponseMismatchError#status_code Bundler::ChecksumMismatchError#status_code Bundler::CorruptBundlerInstallError#status_code Bundler::CyclicDependencyError#status_code Bundler::DeprecatedError#status_code Bundler::DirectoryRemovalError#status_code Bundler::GemNotFound#status_code Bundler::GemRequireError#status_code Bundler::GemfileError#status_code Bundler::GemfileLockNotFound#status_code Bundler::GemfileNotFound#status_code
require "bundler/errors"
registry = Bundler::BundlerError.all_errors
[Bundler::APIResponseInvalidDependenciesError,
 Bundler::APIResponseMismatchError,
 Bundler::ChecksumMismatchError,
 Bundler::CorruptBundlerInstallError,
 Bundler::CyclicDependencyError,
 Bundler::DeprecatedError,
 Bundler::DirectoryRemovalError,
 Bundler::GemNotFound,
 Bundler::GemRequireError,
 Bundler::GemfileError,
 Bundler::GemfileLockNotFound,
 Bundler::GemfileNotFound].each do |kind|
  value = kind.allocate.status_code
  p [kind, value, registry[kind] == value]
end
