# targets: Bundler::FileUtils.chown Bundler::FileUtils.chown_R Bundler::FileUtils::DryRun.chown Bundler::FileUtils::DryRun.chown_R Bundler::FileUtils::NoWrite.chown Bundler::FileUtils::NoWrite.chown_R Bundler::FileUtils::Verbose.chown Bundler::FileUtils::Verbose.chown_R Bundler::FileUtils::Entry_#platform_support
require "bundler"
k = Bundler::FileUtils
[k,k::NoWrite,k::DryRun,k::Verbose].each do |m|
  p [m,m.chown(nil,nil,[],noop: true),m.chown_R(nil,nil,[],noop: true)]
end
p [:block,k::Entry_.new("unused").platform_support { :ok }]
