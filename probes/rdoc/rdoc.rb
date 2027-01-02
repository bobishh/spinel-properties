# targets: RDoc.load_yaml RDoc::I18n::Text#extract_messages RDoc::I18n::Text#translate
require "rdoc"
require "rdoc/i18n/text"
RDoc.load_yaml
x=RDoc::I18n::Text.new("one\n\ntwo\n")
x.extract_messages { |m| p m }
o=Object.new
def o.translate(text) = text.upcase
p x.translate(o)
