# targets: Bundler::FileUtils.private_module_function
require "bundler"
k = Bundler::FileUtils.clone
k.module_eval do
  def probe; :ok; end
end
p [:before, k.public_instance_methods(false).include?(:probe)]
k.private_module_function(:probe)
p [:after, k.private_instance_methods(false).include?(:probe), k.private_methods.include?(:probe), k.send(:probe)]
