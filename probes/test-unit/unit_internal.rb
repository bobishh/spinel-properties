# targets: Test::Unit::TestCase::InternalData#assign_test_data Test::Unit::TestCase::InternalData#elapsed_time Test::Unit::TestCase::InternalData#have_test_data? Test::Unit::TestCase::InternalData#interrupted Test::Unit::TestCase::InternalData#interrupted? Test::Unit::TestCase::InternalData#marshal_dump Test::Unit::TestCase::InternalData#passed? Test::Unit::TestCase::InternalData#problem_occurred Test::Unit::TestCase::InternalData#run_context Test::Unit::TestCase::InternalData#run_context= Test::Unit::TestCase::InternalData#start_time Test::Unit::TestCase::InternalData#test_data Test::Unit::TestCase::InternalData#test_data_label Test::Unit::TestCase::InternalData#test_finished Test::Unit::TestCase::InternalData#test_started Test::Unit::TestCase::InternalData#worker_id Test::Unit::TestCase::InternalData#worker_id= Test::Unit::TestCase::InternalData#marshal_load
require "test/unit/testcase"
k = Test::Unit::TestCase::InternalData
d = k.new
p [:initial, d.elapsed_time, d.have_test_data?, d.passed?, d.interrupted?, d.start_time]
d.assign_test_data("label", false)
d.run_context = :synthetic
d.worker_id = 4
d.test_started
d.test_finished
p [:live, d.elapsed_time >= 0, d.start_time.is_a?(Time), d.run_context, d.worker_id, d.have_test_data?, d.test_data, d.test_data_label]
d.problem_occurred
d.interrupted
copy = k.new
copy.marshal_load(d.marshal_dump)
p [:copied, copy.passed?, copy.interrupted?, copy.test_data_label]
