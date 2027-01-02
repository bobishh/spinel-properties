# targets: SyntaxSuggest.record_dir SyntaxSuggest::Cli#call SyntaxSuggest::Cli#options SyntaxSuggest::Cli#options= SyntaxSuggest::Cli#parse SyntaxSuggest::Cli#parser SyntaxSuggest::CodeSearch#create_blocks_from_untracked_lines SyntaxSuggest::CodeSearch#expand_existing SyntaxSuggest::CodeSearch#push SyntaxSuggest::CodeSearch#record
require "rubygems"
require "syntax_suggest/api"
require "fileutils"
class ExitStatus
  def exit(status)
    p [:status, status]
  end
end
File.write("valid.rb", "value = 1\n")
out = StringIO.new
cli = SyntaxSuggest::Cli.new(argv: ["--no-terminal", "valid.rb"], env: {}, io: out, exit_obj: ExitStatus.new)
cli.options = cli.options.dup
p cli.parser.class
cli.parse
p cli.options[:terminal]
cli.call
p out.string
record = SyntaxSuggest.record_dir("local")
p [record.directory?, File.symlink?("local/last")]
search = SyntaxSuggest::CodeSearch.new("def example\n  def inner\nend\n", record_dir: nil)
search.create_blocks_from_untracked_lines
search.expand_existing
block = SyntaxSuggest::CodeBlock.new(lines: search.code_lines)
p search.record(block: block)
p search.push(block, name: "probe").class
