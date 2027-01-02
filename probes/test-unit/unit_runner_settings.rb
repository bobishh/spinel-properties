# targets: Test::Unit::AutoRunner#base Test::Unit::AutoRunner#base= Test::Unit::AutoRunner#color_scheme Test::Unit::AutoRunner#color_scheme= Test::Unit::AutoRunner#debug_on_failure= Test::Unit::AutoRunner#debug_on_failure? Test::Unit::AutoRunner#default_test_paths Test::Unit::AutoRunner#default_test_paths= Test::Unit::AutoRunner#exclude Test::Unit::AutoRunner#exclude= Test::Unit::AutoRunner#filters Test::Unit::AutoRunner#filters= Test::Unit::AutoRunner#keyword_display Test::Unit::AutoRunner#listeners Test::Unit::AutoRunner#listeners= Test::Unit::AutoRunner#load_config Test::Unit::AutoRunner#load_plain_text_config Test::Unit::AutoRunner#options Test::Unit::AutoRunner#pattern Test::Unit::AutoRunner#pattern= Test::Unit::AutoRunner#prepare Test::Unit::AutoRunner#process_args Test::Unit::AutoRunner#runner_options Test::Unit::AutoRunner#stop_on_failure= Test::Unit::AutoRunner#stop_on_failure? Test::Unit::AutoRunner#suite Test::Unit::AutoRunner#to_run Test::Unit::AutoRunner#to_run= Test::Unit::AutoRunner#workdir Test::Unit::AutoRunner#workdir= Test::Unit::AutoRunner.collector Test::Unit::AutoRunner.default_runner Test::Unit::AutoRunner.default_runner= Test::Unit::AutoRunner.need_auto_run= Test::Unit::AutoRunner.need_auto_run? Test::Unit::AutoRunner.prepare Test::Unit::AutoRunner.register_collector Test::Unit::AutoRunner.register_color_scheme Test::Unit::AutoRunner.register_runner Test::Unit::AutoRunner.runner Test::Unit::AutoRunner.setup_option Test::Unit::AutoRunner.standalone?
require "test/unit/autorunner"
k = Test::Unit::AutoRunner
File.open("test-unit.yml", "wx") { |f| f.puts "{}" }
File.open("options.yml", "wx") { |f| f.puts "runner: local\nlocal_options:\n  level: 2" }
File.open("args.txt", "wx") { |f| f.puts "--basedir 'sample dir'" }
k.need_auto_run = false
p [:initial, k.need_auto_run?, k.standalone?]
k.register_runner(:local) { |r| r.base }
k.register_collector(:sample) { |r| r.to_run }
k.default_runner = :local
scheme = Test::Unit::ColorScheme.new({})
k.register_color_scheme(:local, scheme)
k.prepare { |r| r.listeners << :prepared }
k.setup_option { |r, opts| opts.on("--demo") { r.listeners << :enabled } }

r = k.new(true)
r.load_config("options.yml")
r.load_plain_text_config("args.txt")
p [:initial, r.suite, r.runner_options, r.stop_on_failure?, r.debug_on_failure?]
r.base = "src"
r.workdir = "work"
r.filters = [:one]
r.to_run = ["first.rb"]
r.default_test_paths = ["fallback.rb"]
r.color_scheme = scheme
r.listeners = [:start]
r.stop_on_failure = true
r.debug_on_failure = false
p [:paths, r.base, r.workdir, r.filters, r.to_run, r.default_test_paths]
p [:options, r.color_scheme.equal?(scheme), r.stop_on_failure?, r.debug_on_failure?]
p [:runner, k.runner("local").equal?(k.default_runner), k.default_runner.call(r)]
p [:collector, k.collector("sample").call(r), k.collector(:absent)]
p [:keywords, r.keyword_display([:blue, :black, :green, :blue])]
r.prepare
p [:prepared, r.listeners, r.options.class]
r.pattern = [/first/]
r.exclude = [/other/]
p [:parsed, r.process_args(["--demo", "--pattern=second", "--exclude=skip", "second.rb"])]
p [:after, r.base, r.listeners, r.to_run, r.pattern.map(&:source), r.exclude.map(&:source)]
