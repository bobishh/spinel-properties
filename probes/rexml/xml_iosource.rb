# targets: REXML::IOSource#current_line REXML::IOSource#empty? REXML::IOSource#ensure_buffer REXML::IOSource#match REXML::IOSource#match? REXML::IOSource#read REXML::IOSource#read_until REXML::SourceFactory.create_from
require "rexml/document"
require "stringio"
s = REXML::SourceFactory.create_from(StringIO.new("<r>text</r>"))
s.ensure_buffer
p [:first, s.class, s.match?(/</), s.match(/<r>/, true)[0], s.current_line]
s.read
p [:text, s.read_until("<"), s.read_until(">"), s.empty?]
