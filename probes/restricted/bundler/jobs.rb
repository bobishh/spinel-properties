# targets: Bundler::Worker#stop Bundler::ParallelInstaller::SpecInstallation#spec= Bundler::ParallelInstaller::SpecInstallation#name= Bundler::ParallelInstaller::SpecInstallation#full_name= Bundler::ParallelInstaller::SpecInstallation#dependencies= Bundler::ParallelInstaller::SpecInstallation#post_install_message= Bundler::ParallelInstaller::SpecInstallation#spec Bundler::ParallelInstaller::SpecInstallation#name Bundler::ParallelInstaller::SpecInstallation#full_name Bundler::ParallelInstaller::SpecInstallation#post_install_message Bundler::ParallelInstaller::SpecInstallation#dependencies Bundler::ParallelInstaller::SpecInstallation#has_post_install_message? Bundler::ParallelInstaller::SpecInstallation#ready_to_enqueue? Bundler::ParallelInstaller::SpecInstallation#state Bundler::ParallelInstaller::SpecInstallation#state= Bundler::ParallelInstaller::SpecInstallation#ready_to_install? Bundler::ParallelInstaller::SpecInstallation#dependencies_installed? Bundler::ParallelInstaller::SpecInstallation#error= Bundler::ParallelInstaller::SpecInstallation#to_s Bundler::ParallelInstaller::SpecInstallation#error Bundler::ParallelInstaller::SpecInstallation#failed? Bundler::ParallelInstaller::SpecInstallation#enqueued? Bundler::ParallelInstaller::SpecInstallation#enqueue_with_priority? Bundler::ParallelInstaller::SpecInstallation#installed? Bundler::Worker#enq Bundler::Worker#name Bundler::Worker#deq Bundler::Worker::WrappedException#exception
require "rubygems"
require "bundler"
require "bundler/installer/parallel_installer"
klass = Bundler::ParallelInstaller::SpecInstallation
spec = Gem::Specification.new { |s| s.name = "widget"; s.version = "1" }
item = klass.new(spec)
item.spec = spec
item.name = spec.name
item.full_name = spec.full_name
item.dependencies = []
item.post_install_message = "Ready"
p [item.spec.name,item.name,item.full_name,item.post_install_message,item.dependencies,item.has_post_install_message?,item.ready_to_enqueue?]
item.state = :downloaded
p [item.state,item.ready_to_install?([]),item.dependencies_installed?([])]
item.state = :failed
item.error = "missing"
p [item.to_s,item.error,item.failed?,item.enqueued?,item.enqueue_with_priority?,item.installed?]
pool = Bundler::Worker.new(1,"squares",proc { |n,i| n * n + i })
begin
  pool.enq(6)
  p [pool.name,pool.deq]
ensure
  pool.stop
end
p Bundler::Worker::WrappedException.new(ArgumentError.new("negative")).exception.message
