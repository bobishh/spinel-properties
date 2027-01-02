# targets: Bundler::IncorrectLockfileDependencies#spec Bundler::IncorrectLockfileDependencies#message Bundler::CorruptBundlerInstallError#message Bundler::GemRequireError#orig_exception Bundler::GenericSystemCallError#underlying_error Bundler::YamlSyntaxError#orig_exception Bundler::HTTPError#filter_uri
require "bundler"
s = Gem::Specification.new("demo", "42.0")
e = Bundler::IncorrectLockfileDependencies.new(s)
p [:spec, e.spec.equal?(s), e.message, Bundler::CorruptBundlerInstallError.new(s).message.include?("42.0")]
cause = RuntimeError.new("offline")
cause.set_backtrace(["synthetic.rb:13"])
[Bundler::GemRequireError, Bundler::YamlSyntaxError].each do |k|
  item = k.new(cause,"demo")
  p [k, item.orig_exception == cause, item.message.include?("demo")]
end
p [:system, Bundler::GenericSystemCallError.new(cause,"demo").underlying_error.equal?(cause)]
p [:uri, Bundler::HTTPError.new.filter_uri("https://example.invalid/demo").to_s]
