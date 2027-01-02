# targets: FileUtils.chown FileUtils.chown_R FileUtils::Verbose.chown FileUtils::Verbose.chown_R FileUtils::DryRun.chown FileUtils::DryRun.chown_R FileUtils::NoWrite.chown FileUtils::NoWrite.chown_R FileUtils::Entry_#platform_support FileUtils.private_module_function
require "fileutils"
[FileUtils, FileUtils::DryRun, FileUtils::NoWrite, FileUtils::Verbose].each do |k|
 p [k.chown(nil,nil,[],noop:true),k.chown_R(nil,nil,[],noop:true)]
end
p FileUtils::Entry_.new("item").platform_support { :value }
module FileUtils
 def self_owned_test = 7
end
FileUtils.private_module_function(:self_owned_test)
p [FileUtils.respond_to?(:self_owned_test),FileUtils.private_instance_methods.include?(:self_owned_test)]
