# targets: Test::Unit::CodeSnippetFetcher#fetch Test::Unit::CodeSnippetFetcher#source Test::Unit::Collector#add_suite Test::Unit::Collector#add_test_cases Test::Unit::Collector#filter= Test::Unit::Collector#include? Test::Unit::Collector#sort Test::Unit::Collector::Descendant#collect Test::Unit::Collector::Dir#base Test::Unit::Collector::Dir#base= Test::Unit::Collector::Dir#collect Test::Unit::Collector::Dir#collect_file Test::Unit::Collector::Dir#exclude Test::Unit::Collector::Dir#find_test_cases Test::Unit::Collector::Dir#pattern Test::Unit::Collector::Dir#realdir Test::Unit::Collector::Dir#recursive_collect Test::Unit::Collector::Load#base Test::Unit::Collector::Load#base= Test::Unit::Collector::Load#collect Test::Unit::Collector::Load#default_test_paths Test::Unit::Collector::Load#default_test_paths= Test::Unit::Collector::Load#excludes Test::Unit::Collector::Load#find_test_cases Test::Unit::Collector::Load#patterns Test::Unit::Collector::ObjectSpace#collect Test::Unit::Collector::XML#collect Test::Unit::Collector::XML::Listener#tag_end Test::Unit::Collector::XML::Listener#tag_start Test::Unit::Collector::XML::Listener#test_suites Test::Unit::Collector::XML::Listener#text Test::Unit::FaultLocationDetector#split_backtrace_entry Test::Unit::FaultLocationDetector#target? Test::Unit::TestResult#add_assertion Test::Unit::TestResult#add_pass Test::Unit::TestResult#add_run Test::Unit::TestResult#assertion_count Test::Unit::TestResult#faults Test::Unit::TestResult#pass_count Test::Unit::TestResult#pass_percentage Test::Unit::TestResult#passed? Test::Unit::TestResult#run_count Test::Unit::TestResult#status Test::Unit::TestResult#stop Test::Unit::TestResult#stop_tag Test::Unit::TestResult#stop_tag= Test::Unit::TestResult#summary Test::Unit::TestResult#to_s Test::Unit::UI::Console::ColorizedReadableDiffer#need_diff? Test::Unit::UI::TestRunner#listeners Test::Unit::UI::TestRunner#start Test::Unit::UI::TestRunnerMediator#run Test::Unit::UI::TestRunnerMediator#run_suite Test::Unit::UI::TestRunnerUtilities#run Test::Unit::UI::TestRunnerUtilities#start_command_line_test Test::Unit::Util::Observable#add_listener Test::Unit::Util::Observable#notify_listeners Test::Unit::Util::Observable#remove_listener Test::Unit::Util::ProcWrapper#== Test::Unit::Util::ProcWrapper#eql? Test::Unit::Util::ProcWrapper#hash Test::Unit::Util::ProcWrapper#to_proc Test::Unit::WorkerContext#id Test::Unit::WorkerContext#result Test::Unit::WorkerContext#run_context
require "rubygems"
require "test/unit"
Test::Unit::AutoRunner.need_auto_run = false
require "test/unit/testresult"
require "test/unit/test-suite-runner"
require "test/unit/code-snippet-fetcher"
require "test/unit/fault-location-detector"
require "test/unit/collector/descendant"
require "test/unit/collector/dir"
require "test/unit/collector/load"
require "test/unit/collector/objectspace"
require "test/unit/collector/xml"
require "test/unit/ui/console/testrunner"
require "rexml/parsers/streamparser"
require "stringio"

class SumCase < Test::Unit::TestCase
  def test_sum
    assert_equal 3,1+2
  end
  def test_empty
    assert_equal 0,[].sum
  end
end
unit = Test::Unit
collector = unit::Collector
desc = collector::Descendant.new
desc.filter = ->(test) { test.method_name == "test_sum" }
p [desc.include?(SumCase.new("test_sum")),desc.include?(SumCase.new("test_empty")),desc.collect.size]
suites = []
desc.add_suite(suites,SumCase.suite)
desc.add_test_cases(suites,[SumCase])
p desc.sort(suites).map(&:size)
objects = collector::ObjectSpace.new
objects.filter = ->(test) { test.class == SumCase }
p objects.collect.size

Dir.mkdir("cases")
Dir.mkdir("cases/empty")
File.write("cases/test_product.rb", <<~'RUBY')
  class ProductCase < Test::Unit::TestCase
    def test_product
      assert_equal 6, 2*3
    end
  end
RUBY
directory = collector::Dir.new
directory.base = File.expand_path("cases")
directory.exclude << /skip/
p [File.basename(directory.base),directory.exclude.size,directory.pattern.size,File.basename(directory.realdir("empty"))]
gathered = directory.find_test_cases
p gathered.include?(SumCase)
cases = []
directory.collect_file("test_product.rb",cases,gathered)
p [cases.map(&:size),directory.recursive_collect("empty",gathered).empty?,directory.collect(".").size]
File.write("cases/test_range.rb", <<~'RUBY')
  class RangeCase < Test::Unit::TestCase
    def test_bounds
      assert_include 1..3,2
    end
  end
RUBY
loader = collector::Load.new
loader.base = "cases"
loader.default_test_paths = ["."]
loader.excludes << /product/
p [loader.base.to_s,loader.default_test_paths.map(&:to_s),loader.patterns.size,loader.excludes.size,loader.find_test_cases({}).include?(ProductCase)]
p [loader.collect.size,loader.collect("empty").nil?]
File.write("log.xml","<stream><start-test-suite><test-suite/></start-test-suite></stream>")
p collector::XML.new.collect("log.xml").size
listener = collector::XML::Listener.new
listener.tag_start("stream",{})
listener.tag_start("start-test-suite",{})
listener.tag_start("test-suite",{})
listener.tag_start("start-time",{})
begin
  listener.text("2026-01-02") # outcome: frozen_error
rescue FrozenError => e
  p e.class
end
%w[start-time test-suite start-test-suite stream].each { |tag| listener.tag_end(tag) }
p listener.test_suites.size

file = "cases/test_product.rb"
fetcher = unit::CodeSnippetFetcher.new
p [fetcher.source(file).size,fetcher.fetch(file,3,n_context_line:1),fetcher.fetch("absent.rb",1)]
entry = "#{file}:3:in 'test_product'"
fault = unit::Failure.new("test_product",[entry],"Unexpected product",source_location:[file,2])
detector = unit::FaultLocationDetector.new(fault,fetcher)
p [detector.split_backtrace_entry(entry),detector.target?(entry),detector.target?("unknown"),detector.target?("#{file}:1")]
result = unit::TestResult.new
p [result.pass_percentage,result.passed?,result.status]
changes = []
callback = ->(r) { changes << r.assertion_count }
wrapper = unit::Util::ProcWrapper.new(callback)
other = unit::Util::ProcWrapper.new(callback)
p [wrapper == other,wrapper.eql?(other),wrapper.hash == other.hash,wrapper.to_proc.equal?(callback)]
key = result.add_listener(:count,&callback)
p result.notify_listeners(:count,result)
result.add_assertion
result.add_pass
result.add_run
p [result.remove_listener(:count,key).equal?(callback),result.notify_listeners(:count,result),changes]
p [result.summary,result.to_s,result.pass_count,result.run_count,result.pass_percentage]
result.add_failure(fault)
result.add_run
p [result.faults.map(&:message),result.passed?,result.status,result.pass_percentage]
result.stop_tag = :quit
catch(result.stop_tag) { result.stop }
ctx = unit::TestRunContext.new(unit::TestSuiteRunner)
worker = unit::WorkerContext.new(3,ctx,result)
p [worker.id,worker.run_context.runner_class.name,worker.result.run_count]

ui = unit::UI
config = {output: StringIO.new, use_color:false, progress_row_max:60, test_suite_runner_class:unit::TestSuiteRunner}
runner = ui::Console::TestRunner.new(SumCase.suite,config.dup)
p [runner.listeners.size,runner.start.summary,ui::Console::TestRunner.run(SumCase.suite,config.dup).status]
differ = ui::Console::ColorizedReadableDiffer
p [differ.new(["one"],["two"],runner).need_diff?,differ.new(["same","one"],["same","two"],runner).need_diff?]
mediator = ui::TestRunnerMediator.new(SumCase.suite,config.dup)
p [mediator.run.summary,mediator.run_suite.summary]
raise unless ARGV.empty?
begin
  ui::Console::TestRunner.start_command_line_test # outcome: system_exit
rescue SystemExit => e
  p e.status
end
raise if unit::AutoRunner.need_auto_run?
