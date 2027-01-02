# targets: RBS::CLI::Diff#run RBS::CLI::Diff#run_diff RBS::CLI::Diff#run_markdown RBS::CLI::Validate#run RBS::CLI::Validate::Errors#add RBS::CLI::Validate::Errors#finish
require "rbs"
require "rbs/cli"
require "rbs/cli/diff"
require "rbs/cli/validate"
require "stringio"
Dir.mkdir("before")
Dir.mkdir("after")
File.write("before/book.rbs","class Book\n  def title: () -> String\nend\n")
File.write("after/book.rbs","class Book\n  def title: () -> String?\nend\n")
opts=RBS::CLI::LibraryOptions.new
io=StringIO.new
diff=RBS::CLI::Diff.new(argv:%w[--format diff --type-name Book --before before --after after],library_options:opts,stdout:io)
diff.run
diff.run_diff
diff.run_markdown
p [io.string.include?("title"),io.string.lines.size]
errors=RBS::CLI::Validate::Errors.new(limit:nil,exit_error:false)
errors.add(ArgumentError.new("example"))
begin
  errors.finish
rescue SystemExit => e
  p e.status
end
RBS::CLI::Validate.new(args:[],options:opts).run
p :validated
