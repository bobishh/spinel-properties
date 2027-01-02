# targets: Rake::NameSpace#[] Rake::NameSpace#scope Rake::NameSpace#tasks Rake::TaskManager#[] Rake::TaskManager#clear Rake::TaskManager#current_scope Rake::TaskManager#define_task Rake::TaskManager#in_namespace Rake::TaskManager#intern Rake::TaskManager#last_description Rake::TaskManager#last_description= Rake::TaskManager#lookup Rake::TaskManager#resolve_args Rake::TaskManager#synthesize_file_task Rake::TaskManager#tasks Rake::TaskManager#tasks_in_scope Rake::TaskManager.record_task_metadata Rake::TaskManager.record_task_metadata= Rake.application Rake.with_application Rake.application= Rake.original_dir Rake::Task.scope_name Rake::Task.format_deps Rake::Task#investigation Rake::Task#invoke_prerequisites
require "rake"
orig=Rake.application
k=Rake::TaskManager
old=k.record_task_metadata
k.record_task_metadata=false
Rake.with_application do |app|
  p [Rake.application==app,Rake.original_dir==Dir.pwd]
  app.last_description="local"
  p app.last_description
  p app.resolve_args(["task",[:arg],{"task"=>[:dep]}])
  app.intern(Rake::Task,"one")
  app.define_task(Rake::Task,"two"=>["one"])
  p [app["two"].name,app.lookup("one").name,app.tasks.map(&:name)]
  p [Rake::Task.scope_name(app.current_scope,"x"),Rake::Task.format_deps(["a","b"])]
  found=app.in_namespace(:inside) { app.define_task(Rake::Task,:inner) }
  p [found.scope.path,found[:inner].name,found.tasks.map(&:name)]
  p app.tasks_in_scope(app.current_scope).map(&:name)
  task=app["two"]
  task.invoke_prerequisites(Rake::TaskArguments.new([],[]),Rake::InvocationChain::EMPTY)
  p task.investigation.include?("two")
  File.write("owned","x")
  p app.synthesize_file_task("owned").name
  app.clear
  p app.tasks
end
Rake.application=orig
k.record_task_metadata=old
