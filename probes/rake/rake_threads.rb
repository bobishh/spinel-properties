# targets: Rake.suggested_thread_count Rake::CpuCounter.count Rake::CpuCounter#count Rake::CpuCounter#count_with_default Rake::Application#thread_pool Rake::Application#run_with_threads Rake::Task#invoke_prerequisites_concurrently Rake::ThreadPool#future Rake::ThreadPool#gather_history Rake::ThreadPool#history Rake::ThreadPool#join Rake::ThreadPool#statistics
require "rake"
require "etc"
if Etc.respond_to?(:nprocessors)
 c=Rake::CpuCounter.new
 p [c.count>0,c.count_with_default>0,Rake::CpuCounter.count>0,Rake.suggested_thread_count>0]
end
a=Rake::Application.new
a.options.thread_pool_size=1
a.run_with_threads do
 t=a.thread_pool
 t.gather_history
 p t.future(2){|x|x+5}.value
 p [t.statistics.keys.sort,t.history.is_a?(Array)]
 task=a.define_task(Rake::Task,:empty)
 task.invoke_prerequisites_concurrently(Rake::TaskArguments.new([],[]),Rake::InvocationChain::EMPTY)
 t.join
end
