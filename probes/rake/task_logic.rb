# targets: Rake::Task#actions Rake::Task#add_description Rake::Task#all_prerequisite_tasks Rake::Task#already_invoked Rake::Task#application Rake::Task#application= Rake::Task#arg_description Rake::Task#arg_names Rake::Task#clear Rake::Task#clear_actions Rake::Task#clear_args Rake::Task#clear_comments Rake::Task#clear_prerequisites Rake::Task#comment Rake::Task#comment= Rake::Task#enhance Rake::Task#execute Rake::Task#full_comment Rake::Task#inspect Rake::Task#invoke Rake::Task#locations Rake::Task#name Rake::Task#name_with_args Rake::Task#needed? Rake::Task#order_only_prerequisites Rake::Task#prereqs Rake::Task#prerequisite_tasks Rake::Task#prerequisites Rake::Task#reenable Rake::Task#scope Rake::Task#set_arg_names Rake::Task#source Rake::Task#sources Rake::Task#sources= Rake::Task#timestamp Rake::Task#to_s Rake::Task#| Rake::Task.[] Rake::Task.clear Rake::Task.define_task Rake::Task.task_defined? Rake::Task.tasks
require "rake"
events=[]
t=Rake::Task
one=t.define_task(:one) {events << :first}
two=t.define_task(two: [:one]) {events << :two}
two.application=Rake.application
two.set_arg_names([:path])
two.comment="second"
two.add_description("more")
two.enhance { events << :extra }
two.sources=["a","b"]
two | [:one]
p [two.sources,two.source,two.name,two.to_s,two.name_with_args,two.arg_names,two.arg_description,two.actions.size,two.comment,two.full_comment]
p [two.needed?,two.timestamp.class,two.prereqs,two.prerequisites,two.order_only_prerequisites,two.inspect,two.prerequisite_tasks.map(&:name),two.all_prerequisite_tasks.map(&:name)]
p [two.application==Rake.application,two.locations,two.scope.to_s,t.tasks.map(&:name),t[:one]==one,t.task_defined?(:absent)]
p two.already_invoked
two.invoke
two.invoke
two.reenable
two.invoke
two.execute
p [two.already_invoked,events]
two.clear_actions
two.clear_prerequisites
two.clear_args
two.clear_comments
two.clear
p [two.actions,two.arg_names,two.comment,two.prerequisites]
t.clear
p t.tasks
