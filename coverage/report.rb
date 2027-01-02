require "fileutils"
require_relative "trace"

module Catalog
  def self.cases
    rows = {}
    %w[old new].each do |cohort|
      File.foreach(File.join(__dir__, "../cases/#{cohort}.tsv"), chomp: true) do |line|
        suite, family, targets, = line.split("\t")
        raise "Duplicate family #{family}" if rows.key?(family)
        rows[family] = [suite, targets.split(",")]
      end
    end
    rows
  end

  def self.report(traces, cases)
    pairs = []
    outside = []
    inventory = ProbeTrace::INVENTORY.to_set
    traces.each do |family, trace|
      suite, targets = cases.fetch(family)
      raise "Wrong suite for #{family}" unless suite == trace.fetch("suite")
      declared = Hash.new { |h, k| h[k] = [] }
      targets.each do |target|
        if (key = ProbeTrace.resolve(target))
          declared[key] << target
        else
          reason = target.start_with?("Ruby::") ? "language" : "outside_inventory"
          outside << {suite:, family:, target:, reason:}
        end
      end

      calls = trace.fetch("calls")
      nested = trace.fetch("nested")
      (declared.keys | calls.keys | nested.keys).sort.each do |key|
        next unless inventory.include?(key)
        names = declared[key]
        count = calls.fetch(key, 0)
        indirect = nested.fetch(key, 0)
        receivers = trace.fetch("receivers").fetch(key, {})
        matched = names.select { |name| name == key || receivers.key?(name.split(/[.#]/).first) }
        status = if names.empty?
                   count.positive? ? "incidental" : "nested"
                 elsif count.zero?
                   indirect.positive? ? "nested_only" : "unobserved"
                 elsif matched.empty?
                   "ambiguous"
                 else
                   "observed"
                 end
        pairs << {suite:, family:, method: key, targets: names, status:, calls: count,
                  nested: indirect, receivers: receivers.keys.sort}
      end
    end

    grouped = pairs.group_by { |row| row[:method] }
    methods = inventory.map do |key|
      rows = grouped.fetch(key, [])
      {method: key, targeted_by: rows.filter_map { |r| r[:family] unless r[:targets].empty? },
       observed_targets: rows.filter_map { |r| r[:family] if r[:status] == "observed" },
       observed_in: rows.filter_map { |r| r[:family] if r[:calls].positive? },
       sample_calls: rows.sum { |r| r[:calls] }, nested_calls: rows.sum { |r| r[:nested] }}
    end
    summary = {families: traces.size, samples: traces.values.sum { |t| t.fetch("samples") },
               inventory: inventory.size, targets: methods.count { |m| m[:targeted_by].any? },
               observed_targets: methods.count { |m| m[:observed_targets].any? },
               observed: methods.count { |m| m[:observed_in].any? },
               target_pairs: pairs.count { |p| p[:targets].any? },
               pairs_by_status: pairs.map { |p| p[:status] }.tally,
               outside: outside.map { |o| o[:reason] }.tally}
    {summary:, methods:, pairs:, outside:}
  end

  def self.write(dir, data)
    FileUtils.mkdir_p(dir)
    File.write(File.join(dir, "catalog.json"), JSON.pretty_generate(data) + "\n")
    {methods: %i[method targeted_by observed_targets observed_in sample_calls nested_calls],
     pairs: %i[suite family method targets status calls nested receivers],
     outside: %i[suite family target reason]}.each do |name, fields|
      File.open(File.join(dir, "#{name}.tsv"), "w") do |f|
        f.puts fields.join("\t")
        data.fetch(name).each do |row|
          f.puts row.fetch_values(*fields).map { |v| Array(v).join(",") }.join("\t")
        end
      end
    end
  end
end

if $PROGRAM_NAME == __FILE__
  traces = JSON.parse(File.read(ARGV.fetch(0)))
  data = Catalog.report(traces, Catalog.cases)
  Catalog.write(ARGV.fetch(1), data)
  puts JSON.generate(data[:summary])
end
