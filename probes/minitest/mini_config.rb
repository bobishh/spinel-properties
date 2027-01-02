# targets: Minitest.cattr_accessor Minitest.extensions Minitest.extensions= Minitest.init_plugins Minitest.register_plugin Minitest.process_args Minitest.reporter Minitest.reporter= Minitest.seed Minitest.seed= Minitest.parallel_executor Minitest.parallel_executor= Minitest.info_signal Minitest.info_signal= Minitest.allow_fork Minitest.allow_fork=
require "minitest"
module MiniPlugin
  def self.minitest_plugin_init(options)
    options[:probe] = true
  end
end
Minitest.cattr_accessor(:local_fixture)
Minitest.local_fixture = 7
Minitest.seed = 123
Minitest.allow_fork = false
Minitest.info_signal = nil
Minitest.reporter = Minitest::AbstractReporter.new
Minitest.parallel_executor = Minitest.parallel_executor
p [:state, Minitest.local_fixture, Minitest.seed, Minitest.allow_fork, Minitest.info_signal, Minitest.reporter.class]
Minitest.extensions = []
Minitest.register_plugin(MiniPlugin)
options = Minitest.process_args(["--seed", "4"])
Minitest.init_plugins(options)
p [:plugin, Minitest.extensions.include?(MiniPlugin), options[:probe], options[:seed]]
