# targets: Minitest::VendoredPathExpander#process Minitest::VendoredPathExpander#expand_dirs_to_files Minitest::VendoredPathExpander#glob Minitest::VendoredPathExpander#path Minitest::VendoredPathExpander#process_file Minitest::VendoredPathExpander#filter_files Minitest::VendoredPathExpander#process_flags Minitest::PathExpander#by_line= Minitest::PathExpander#process_args Minitest::PathExpander#by_line Minitest::PathExpander#process_flags Minitest::PathExpander#post_process Minitest::PathExpander#tests_by_class Minitest::PathExpander#all_tests Minitest::PathExpander::TM.new Minitest::PathExpander::TM.source_for Minitest::PathExpander::TM.cache Minitest::PathExpander::TM#path Minitest::PathExpander::TM#line_s Minitest::PathExpander::TM#lines Minitest::PathExpander::TM#include? Minitest::PathExpander#handle_missing_tests? Minitest::PathExpander#tests_to_regexp Minitest::PathExpander::TM#name Minitest::PathExpander::TM.[] Minitest::PathExpander::TM.inspect Minitest::PathExpander::TM.members Minitest::PathExpander::TM#klass Minitest::PathExpander::TM#to_s
require "rubygems"
require "minitest"
require "minitest/path_expander"
require "stringio"
Dir.mkdir("test")
file = "test/demo_test.rb"
File.write(file, <<~TESTS)
  class FixtureCase < Minitest::Test
    def test_first
      assert_equal 2, 1 + 1
    end
    def test_second
      assert true
    end
  end
TESTS
File.write("test/skip_test.rb","# Excluded fixture")
File.write("list.txt","test\n-test/skip_test.rb\n")
exp = Minitest::VendoredPathExpander.new(["@list.txt","--seed","2"],"**/*_test.rb","test")
p [exp.args,exp.glob,exp.path,exp.expand_dirs_to_files("test"),exp.process_file("list.txt")]
p exp.filter_files(exp.expand_dirs_to_files("test"),StringIO.new("test/skip_test.rb\n"))
exp.process { |path| require File.expand_path(path) }
p exp.args
selection = Minitest::PathExpander.new([file + ":3","-Itest","--verbose"])
selection.process { |path| p path }
p [selection.by_line,selection.args,selection.tests_to_regexp(selection.all_tests),selection.tests_to_regexp(selection.tests_by_class)]
tm = Minitest::PathExpander::TM
one = tm.new(FixtureCase,:test_first)
two = tm[FixtureCase,:test_second]
p [tm.inspect,tm.members,tm.source_for(FixtureCase.instance_method(:test_first)).lines.size,tm.cache.size]
p [one.klass.name,one.name,one.path,one.lines,one.line_s,one.to_s,one.include?(4),one.include?(5..7),two.to_s]
selection.by_line = {file=>[9]}
p selection.handle_missing_tests?(selection.tests_by_class)
