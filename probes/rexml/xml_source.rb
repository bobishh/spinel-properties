# targets: REXML::Source#buffer REXML::Source#current_line REXML::Source#drop_parsed_content REXML::Source#empty? REXML::Source#encoding REXML::Source#ensure_buffer REXML::Source#line REXML::Source#match REXML::Source#match? REXML::Source#peek_byte REXML::Source#position REXML::Source#position= REXML::Source#read REXML::Source#read_until REXML::Source#scan_byte REXML::Source#skip_spaces REXML::Source#buffer_encoding= REXML::Source#encoding=
require "rexml/document"
s = REXML::Source.new(+"  abc,tail")
s.encoding = "UTF-8"
s.buffer_encoding = "UTF-8"
s.ensure_buffer
p [:head, s.line, s.current_line, s.encoding, s.buffer, s.empty?, s.position]
s.skip_spaces
p [:peek, s.peek_byte, s.scan_byte, s.position]
s.position = 2
p [:match, s.match?(/abc/), s.match(/a/, true)[0], s.read_until(",")]
s.drop_parsed_content
p [:tail, s.read, s.read_until("!"), s.empty?]
