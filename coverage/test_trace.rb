# frozen_string_literal: true
require "json"
require "open3"
require "tmpdir"
require "minitest/autorun"

class TraceTest < Minitest::Test
  def setup
    @dir = Dir.mktmpdir
    File.write(path("sample.rb"), <<~'SOURCE')
      require "json"
      def decode_string(token)
        [token].pack("H*").force_encoding("UTF-8")
      end
      def result_value(result)
        [result.inspect.bytes, [42].pack("C")]
      end
      def run_request(f)
        value = decode_string(f[1])
        case f[0]
        when "decode" then return value
        end
        queue = Thread::Queue.new
        queue << value << value
        [queue.pop, queue.deq].fetch_values(0)
        Enumerator.product([value], [1, 2]).size
        lazy = [value].lazy
        def lazy.method(*) = raise("receiver method override")
        lazy.force
        JSON.parse([value.ord, value.ord].pack("w*"))
      end
      STDOUT.sync = true
      STDIN.each_line do |line|
        result = run_request(line.chomp.split(":", -1))
        puts "value:" + result_value(result).inspect
      end
    SOURCE
    File.write(path("index.tsv"), "sample\tdecode\t1\t1\nsample\ttarget\t1\t1\n")
    %w[decode target].each { |f| File.write(path("#{f}.txt"), "#{f}:31\n") }
  end

  def teardown
    FileUtils.remove_entry(@dir)
  end

  def path(file) = File.join(@dir, file)

  def scan
    out, err, status = Open3.capture3(RbConfig.ruby, File.join(__dir__, "scan.rb"), @dir, path("trace.json"))
    assert status.success?, out + err
    JSON.parse(File.read(path("trace.json")))
  end

  def test_probe_and_decoder_share_pack
    traces = scan
    calls = traces.fetch("target").fetch("calls")
    %w[Thread::Queue#pop Thread::Queue#deq Array#fetch_values Array#pack JSON.parse].each do |name|
      assert_equal 1, calls[name], name
    end
    assert_equal 1, calls["Enumerator::Product#size"]
    assert_equal 1, calls["Enumerator::Lazy#force"]
    refute calls.key?("Enumerable#force")
    assert_equal 1, traces["target"].fetch("nested").fetch("Array#fetch")
    assert_empty traces["decode"].fetch("calls")
    assert_empty traces["decode"].fetch("nested")
  end

  def test_reject_different_replies
    File.write(path("sample.rb"), File.read(path("sample.rb")).sub('puts "value:"', 'puts (defined?(ProbeTrace)).to_s + "value:"'))
    _, err, status = Open3.capture3(RbConfig.ruby, File.join(__dir__, "scan.rb"), @dir, path("trace.json"))
    refute status.success?
    assert_includes err, "tracing changed worker replies"
    refute File.exist?(path("trace.json"))
  end

  def test_reject_missing_inputs
    File.write(path("decode.txt"), "")
    _, err, status = Open3.capture3(RbConfig.ruby, File.join(__dir__, "scan.rb"), @dir, path("trace.json"))
    refute status.success?
    assert_includes err, "decode"
    refute File.exist?(path("trace.json"))
  end
end

class CatalogTest < Minitest::Test
  def test_only_same_family_and_receiver_support_a_target
    require_relative "report"
    traces = {
      "x" => {"suite" => "test", "samples" => 1, "calls" => {"Numeric#quo" => 1},
              "receivers" => {"Numeric#quo" => {"Float" => 1}}, "nested" => {"Array#pack" => 1}},
      "y" => {"suite" => "test", "samples" => 1, "calls" => {"Array#pack" => 1},
              "receivers" => {"Array#pack" => {"Array" => 1}}, "nested" => {}}
    }
    cases = {"x" => ["test", %w[Integer#quo Array#pack Ruby::break]], "y" => ["test", %w[Array#join]]}
    report = Catalog.report(traces, cases)
    assert_equal 0, report[:summary][:observed_targets]
    assert_equal %w[ambiguous nested_only incidental unobserved].sort, report[:pairs].map { |p| p[:status] }.sort
    assert_equal ["Ruby::break"], report[:outside].map { |o| o[:target] }
    traces["x"]["receivers"]["Numeric#quo"] = {"Integer" => 1}
    assert_equal 1, Catalog.report(traces, cases)[:summary][:observed_targets]
    assert_raises(KeyError) { Catalog.report(traces, cases.except("x")) }
  end
end
