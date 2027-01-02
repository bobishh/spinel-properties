# targets: Integer#threads_do Minitest::TestTask#define Minitest::TestTask#extra_args Minitest::TestTask#extra_args= Minitest::TestTask#framework Minitest::TestTask#framework= Minitest::TestTask#libs Minitest::TestTask#libs= Minitest::TestTask#make_test_cmd Minitest::TestTask#name Minitest::TestTask#name= Minitest::TestTask#process_env Minitest::TestTask#test_globs Minitest::TestTask#test_globs= Minitest::TestTask#test_prelude Minitest::TestTask#test_prelude= Minitest::TestTask#verbose Minitest::TestTask#verbose= Minitest::TestTask#warning Minitest::TestTask#warning= Minitest::TestTask.create
require "minitest/test_task"
# Inspect command construction without invoking a Rake task.
plan = Minitest::TestTask.new(:sample)
plan.extra_args = ["-v"]
plan.framework = "require 'minitest'"
plan.libs = ["lib"]
plan.name = :dry
plan.test_globs = ["spec/*.rb"]
plan.test_prelude = "a = 3"
plan.verbose = false
plan.warning = true
ENV["A"] = "--name 'test one'"
plan.process_env
p [plan.name,plan.test_globs,plan.test_prelude,plan.verbose,plan.warning]
p [plan.extra_args, plan.libs, plan.framework, plan.make_test_cmd.include?("test")]
plan.define
Minitest::TestTask.create(:empty) { |t| t.test_globs = [] }
p [Rake::Task.task_defined?(:dry), Rake::Task.task_defined?(:empty)]
seen=[]
1.threads_do([3,2,1]) { |v| seen << v }
p seen
