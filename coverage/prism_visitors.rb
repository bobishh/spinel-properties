# frozen_string_literal: true

# Emit a direct call per node. Dynamic sends exercise a different compiler path.
module PrismVisitors
  NODES = File.readlines(File.expand_path("../cases/prism.tsv", __dir__), chomp: true)
              .map { |line| line.split("\t", 2) }.freeze
  module_function

  def expand(template)
    header, body = template.split("\n", 2)
    targets = header.delete_prefix("# targets: ").split
    prefix = targets.pop.delete_suffix("*")
    targets.concat(NODES.map { |node, _| prefix + node })
    calls = NODES.map do |node, source|
      code = "code = #{source}\n"
      code << "node = Prism.parse(code).value.breadth_first_search { |item| item.type == :#{node} }\n"
      if prefix == "Prism::Translation::Ripper#visit_"
        code << "visitor = Prism::Translation::Ripper.new(code)\n"
        if node == "missing_node"
          next code + "begin\n  visitor.visit_missing_node(node)\nrescue RuntimeError => error\n  p error.message\nend\n"
        end
      end
      result = prefix == "Prism::MutationCompiler#visit_" ? "type" : "class"
      code + "p [node.type, visitor.visit_#{node}(node).#{result}]\n"
    end
    "# targets: #{targets.sort.join(' ')}\n" + body.sub("# visit each node\n") { calls.join }
  end
end
