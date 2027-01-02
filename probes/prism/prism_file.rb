# targets: Prism.dump_file Prism.lex_file Prism.parse_file Prism.parse_file_comments Prism.parse_file_failure? Prism.parse_file_success? Prism.parse_lex_file Prism.profile_file
require "prism"
file = __FILE__
parsed = Prism.parse_file(file)
combined = Prism.parse_lex_file(file)
lexed = Prism.lex_file(file)
p [:file, parsed.success?, Prism.parse_file_success?(file), Prism.parse_file_failure?(file)]
p [:combined, combined.value.first === parsed.value, lexed.value.length == combined.value.last.length]
p [:comments, Prism.parse_file_comments(file).first.slice.start_with?("# targets:")]
p [:dump, Prism.dump_file(file).bytesize > 0, Prism.profile_file(file)]
