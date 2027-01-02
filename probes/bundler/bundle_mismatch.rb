# targets: Bundler::ChecksumMismatchError#mismatch_resolution_instructions Bundler::ChecksumMismatchError#message
require "bundler/errors"
Entry = Struct.new(:to_lock,:sources,:removable?,:removal_instructions)
[false,true].each do |a|
  [false,true].each do |b|
    x = Entry.new("first",["source-a"],a,"note-a")
    y = Entry.new("second",["source-b"],b,"note-b")
    e = Bundler::ChecksumMismatchError.new("demo",x,y)
    instructions = e.mismatch_resolution_instructions.to_s
    p [a, b, instructions.include?("note-a"), instructions.include?("note-b"), e.message.include?("source-b")]
  end
end
