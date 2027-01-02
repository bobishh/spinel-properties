# targets: Coverage.line_stub Coverage.peek_result Coverage.result Coverage.resume Coverage.running? Coverage.setup Coverage.start Coverage.state Coverage.supported? Coverage.suspend
require "coverage"
File.write("measured.rb","a=1\na+1\n")
p [Coverage.supported?(:lines),Coverage.state,Coverage.running?,Coverage.line_stub("measured.rb")]
Coverage.setup(lines:true)
Coverage.resume
load "./measured.rb"
Coverage.suspend
p Coverage.peek_result.values
p Coverage.result.values
Coverage.start
p [Coverage.running?,Coverage.result.size]
