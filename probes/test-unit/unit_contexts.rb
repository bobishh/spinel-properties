# targets: Test::Unit::TestThreadRunContext#parallel_unsafe_tests Test::Unit::TestThreadRunContext#parallel_unsafe_tests= Test::Unit::TestThreadRunContext#progress_block Test::Unit::TestThreadRunContext#progress_block= Test::Unit::TestThreadRunContext#queue Test::Unit::TestProcessRunContext#progress_block Test::Unit::TestProcessRunContext#progress_block= Test::Unit::TestProcessRunContext#test_names Test::Unit::TestRunContext#runner_class
require "test/unit/test-thread-run-context"
require "test/unit/test-process-run-context"
a = Test::Unit::TestThreadRunContext.new(String, [])
b = Test::Unit::TestProcessRunContext.new(Array)
p [:before, a.runner_class, b.runner_class, a.queue, b.test_names, a.parallel_unsafe_tests]
a.progress_block = proc { |v| v + 1 }
b.progress_block = a.progress_block
a.parallel_unsafe_tests = ["single"]
p [:events, a.progress_block.call(2), b.progress_block.call(0), a.parallel_unsafe_tests]
