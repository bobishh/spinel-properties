# targets: Minitest::Bisect#culprits= Minitest::Bisect#failures= Minitest::Bisect#reset Minitest::Bisect#seen_bad= Minitest::Bisect#tainted= Minitest::Bisect#failures Minitest::Bisect#seen_bad Minitest::Bisect#tainted? Minitest::Bisect#culprits Minitest::Server.run Minitest::Server.path Minitest::Server#client= Minitest::Server#client Minitest.plugin_server_options Minitest.plugin_server_init Minitest::ServerReporter#start Minitest::Server#start Minitest::Bisect#minitest_start Minitest::ServerReporter#record Minitest::ServerReporter#sanitize Minitest::Server#result Minitest::Bisect#minitest_result Minitest::ServerReporter#report Minitest::Server#report Minitest::Bisect#tainted Minitest::Bisect#map_failures Minitest::Server#quit Minitest::Server.stop Minitest::Bisect#re_escape Minitest::Bisect#build_re Minitest::Bisect#build_files_cmd Minitest::Bisect#build_methods_cmd Minitest::VendoredPathExpander#args= Minitest::VendoredPathExpander#glob= Minitest::VendoredPathExpander#path= Minitest::Bisect::PathExpander#rb_flags= Minitest::Bisect::PathExpander#process_flags Minitest::Bisect::PathExpander#rb_flags Minitest::Bisect.run Minitest::Bisect#run Minitest::VendoredPathExpander#pre_process Minitest::VendoredPathExpander#process_args Minitest::VendoredPathExpander#post_process Minitest::Bisect#bisect_methods Minitest::Bisect#time_it
require "rubygems"
require "minitest"
require "minitest/server_plugin"
require "stringio"
require "optparse"
# Supply a local callback registry in place of the DRb dependency.
Dir.mkdir("fixtures")
File.write("fixtures/drb.rb", <<~BACKEND)
  module DRb
    class << self
      attr_reader :uri, :receiver
      def start_service(uri, receiver)
        @uri = uri
        @receiver = receiver
      end
      def stop_service
        @uri = @receiver = nil
      end
    end
  end
  class DRbObject
    def self.new_with_uri(uri)
      raise "unregistered receiver" unless File.dirname(uri) == File.dirname(DRb.uri)
      DRb.receiver
    end
  end
BACKEND
$LOAD_PATH.unshift(File.expand_path("fixtures"))
require "drb"
raise "expected callback registry" unless DRb.respond_to?(:receiver)
require "minitest/bisect"
class Minitest::Bisect
  # Replace process execution with an ordered stream of synthetic test outcomes.
  private
  def system(command)
    ordered = !command.include?(' -n "') || command.include?("test_setup")
    minitest_start
    minitest_result("demo_test.rb","Demo","test_setup",[],1,0.01) if ordered
    errors = ordered ? [Minitest::Assertion.new("wrong order")] : []
    minitest_result("demo_test.rb","Demo","test_total",errors,2,0.02)
    errors.empty?
  end
end
bisect = Minitest::Bisect.new
bisect.reset
p [bisect.seen_bad,bisect.tainted?,bisect.culprits,bisect.failures]
server = Minitest::Server.run(bisect) # outcome=test_double
p [server.client == bisect,File.basename(Minitest::Server.path(12))]
opts = OptionParser.new
Minitest.reporter = Minitest::CompositeReporter.new
Minitest.plugin_server_options(opts,{})
opts.parse!(["--server=12"])
Minitest.plugin_server_init({}) # outcome=test_double
reporter = Minitest.reporter.reporters.first
reporter.start
pass = Minitest::Result.new("test_setup")
pass.klass = "Demo"
pass.source_location = [File.expand_path("demo_test.rb"),2]
pass.assertions = 1
pass.time = 0.01
reporter.record(pass)
bad = Minitest::Result.new("test_total")
bad.klass = "Demo"
bad.source_location = [File.expand_path("demo_test.rb"),5]
bad.assertions = 2
bad.time = 0.02
bad.failures = [Minitest::Assertion.new("wrong order")]
reporter.record(bad)
reporter.report
p [bisect.seen_bad,bisect.tainted,bisect.culprits,bisect.failures.keys,bisect.map_failures]
error = ArgumentError.new("invalid")
error.set_backtrace(["demo_test.rb:5"])
errors = reporter.sanitize([Minitest::UnexpectedError.new(error),Minitest::Skip.new("optional")])
p [errors.map { |e| e.class.name },errors.first.error.class.name,errors.first.error.backtrace]
server.quit # outcome=test_double
p DRb.receiver.nil?
bisect.reset
bisect.culprits = ["Demo#test_setup"]
bisect.minitest_result("demo_test.rb","Demo","test_other",[Minitest::Skip.new("optional")],0,0.01)
p [bisect.culprits,bisect.seen_bad,bisect.map_failures]
p [bisect.re_escape("input?"),bisect.build_re(["Demo#test_one","Demo#test_two"])]
cmd = bisect.build_files_cmd(["demo_test.rb"],["-Itest"],["--seed","1"])
p bisect.build_methods_cmd(cmd,["Demo#test_setup"],["Demo#test_total"]).include?("test_total")
flags = Minitest::Bisect::PathExpander.new
p [flags.process_flags(["-Ilib","-w","--seed","5"]),flags.rb_flags]
Dir.mkdir("test")
File.write("test/demo_test.rb","class Demo; end")
stdout = $stdout
$stdout = StringIO.new
Minitest::Bisect.run(["test/demo_test.rb","--seed","1"]) # outcome=test_double
result = $stdout.string
$stdout = stdout
p [result.include?("Minimal methods found"),result.include?("Demo#test_setup"),result.include?("Final reproduction"),DRb.receiver.nil?]
