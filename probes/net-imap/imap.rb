# targets: Net::IMAP::ResponseError#response Net::IMAP::ResponseError#response= Net::IMAP::ResponseParseError#== Net::IMAP::ResponseParseError#detailed_message Net::IMAP::ResponseParseError#lex_state Net::IMAP::ResponseParseError#parser_class Net::IMAP::ResponseParseError#parser_methods Net::IMAP::ResponseParseError#pos Net::IMAP::ResponseParseError#processed_string Net::IMAP::ResponseParseError#remaining_string Net::IMAP::ResponseParseError#string Net::IMAP::ResponseParseError#token Net::IMAP::ResponseTooLargeError#bytes_read Net::IMAP::ResponseTooLargeError#literal_size Net::IMAP::ResponseTooLargeError#max_response_size
require "net/imap"
k=Net::IMAP
packet=k::TaggedResponse.new("a1","NO",k::ResponseText.new(nil,"invalid"),"a1 NO invalid")
e=k::ResponseError.new(packet)
p e.response.name
e.response=packet
p e.response.tag
z=k::ResponseTooLargeError.new("limit",bytes_read:12,literal_size:50,max_response_size:13)
p [z.bytes_read,z.literal_size,z.max_response_size]
begin
 k::ResponseParser.new.parse("* 1 FETCH (\r\n")
rescue k::ResponseParseError => e
 p [e==e.dup,e.string,e.processed_string,e.remaining_string,e.pos,e.token,e.lex_state,e.parser_class,e.parser_methods.class,e.detailed_message(highlight:false).class]
end
