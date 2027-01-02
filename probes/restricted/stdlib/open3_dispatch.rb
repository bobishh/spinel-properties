# targets: Open3.capture2 Open3.capture2e Open3.capture3 Open3.pipeline Open3.pipeline_r Open3.pipeline_rw Open3.pipeline_start Open3.pipeline_w Open3.popen2 Open3.popen2e Open3.popen3
require "open3"
# Double the process boundary. Keep the argument and pipe routing logic.
def Open3.spawn(*command, options)
  p [command, options.keys.map(&:to_s).sort, options[:out] == options[:err]]
  raise Errno::ENOENT, "fixture"
end
def missing(operation)
  yield
rescue Errno::ENOENT => e
  p [operation, e.class]
end
missing(:popen2) { Open3.popen2("absent-fixture", "sample") }
missing(:popen2e) { Open3.popen2e("absent-fixture") }
missing(:popen3) { Open3.popen3("absent-fixture") }
missing(:capture2) { Open3.capture2("absent-fixture", stdin_data: "input") }
missing(:capture2e) { Open3.capture2e("absent-fixture", binmode: true) }
missing(:capture3) { Open3.capture3("absent-fixture") }
missing(:pipeline) { Open3.pipeline(["absent-fixture"], ["other"]) }
missing(:pipeline_r) { Open3.pipeline_r(["absent-fixture"]) }
missing(:pipeline_w) { Open3.pipeline_w(["absent-fixture"]) }
missing(:pipeline_rw) { Open3.pipeline_rw(["absent-fixture"]) }
missing(:pipeline_start) { Open3.pipeline_start(["absent-fixture"]) }
