# targets: Hoe::Minitest#initialize_minitest Hoe::Minitest#minitest? Hoe::Minitest#define_minitest_tasks Minitest::ErrorOnWarning#warn
require "rubygems"
require "hoe/minitest"
# Hoe host API supplied by in-memory project object.
class Project
  include Hoe::Minitest
  attr_accessor :name, :testlib
  attr_reader :dependencies
  def initialize
    @dependencies = []
  end
  def dependency(name, requirement, scope)
    @dependencies << [name,requirement,scope]
  end
end
def Hoe.add_include_dirs(dir)
  @lib = File.basename(dir)
end
prj = Project.new
prj.name = "fixture"
prj.initialize_minitest # outcome=test_double
prj.define_minitest_tasks # outcome=test_double
p [prj.minitest?,prj.testlib,prj.dependencies]
prj.name = "minitest"
p prj.minitest?
require "minitest/error_on_warning"
begin
  Warning.warn("obsolete",category: :deprecated) # outcome=MinitestUnexpectedWarning
rescue Minitest::UnexpectedWarning => e
  p [e.class.name,e.message]
end
