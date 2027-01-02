# targets: Prism::Relocation.filepath Prism::Relocation.string Prism::Relocation::CharacterColumnsField#fields Prism::Relocation::CharacterOffsetsField#fields Prism::Relocation::CodeUnitColumnsField#encoding Prism::Relocation::CodeUnitColumnsField#fields Prism::Relocation::CodeUnitColumnsField#repository Prism::Relocation::CodeUnitOffsetsField#encoding Prism::Relocation::CodeUnitOffsetsField#fields Prism::Relocation::CodeUnitOffsetsField#repository Prism::Relocation::ColumnsField#fields Prism::Relocation::CommentsField::Comment#slice Prism::Relocation::Entry#comments Prism::Relocation::Entry#end_character_column Prism::Relocation::Entry#end_character_offset Prism::Relocation::Entry#end_code_units_column Prism::Relocation::Entry#end_code_units_offset Prism::Relocation::Entry#end_column Prism::Relocation::Entry#end_line Prism::Relocation::Entry#end_offset Prism::Relocation::Entry#filepath Prism::Relocation::Entry#leading_comments Prism::Relocation::Entry#reify! Prism::Relocation::Entry#start_character_column Prism::Relocation::Entry#start_character_offset Prism::Relocation::Entry#start_code_units_column Prism::Relocation::Entry#start_code_units_offset Prism::Relocation::Entry#start_column Prism::Relocation::Entry#start_line Prism::Relocation::Entry#start_offset Prism::Relocation::Entry#trailing_comments Prism::Relocation::FilepathField#fields Prism::Relocation::FilepathField#value Prism::Relocation::LeadingCommentsField#fields Prism::Relocation::LinesField#fields Prism::Relocation::OffsetsField#fields Prism::Relocation::Repository#character_columns Prism::Relocation::Repository#character_offsets Prism::Relocation::Repository#code_unit_columns Prism::Relocation::Repository#code_unit_offsets Prism::Relocation::Repository#code_units_cache Prism::Relocation::Repository#columns Prism::Relocation::Repository#comments Prism::Relocation::Repository#enter Prism::Relocation::Repository#entries Prism::Relocation::Repository#fields Prism::Relocation::Repository#filepath Prism::Relocation::Repository#leading_comments Prism::Relocation::Repository#lines Prism::Relocation::Repository#offsets Prism::Relocation::Repository#reify! Prism::Relocation::Repository#source Prism::Relocation::Repository#trailing_comments Prism::Relocation::Source#code_units_cache Prism::Relocation::Source#result Prism::Relocation::Source#value Prism::Relocation::SourceFilepath#result Prism::Relocation::SourceString#result Prism::Relocation::TrailingCommentsField#fields
require "rubygems"
require "prism"
require "prism/relocation"
text = "# label\nname = 'été' # note\n"
File.write("local.rb", text)
repo = Prism::Relocation.filepath("local.rb")
src = repo.source
p [src.value, src.code_units_cache(Encoding::UTF_16LE).class, repo.code_units_cache(Encoding::UTF_16LE).class]
result = src.result
result.attach_comments!
node = result.value.statements.body.first
loc = node.location
repo.filepath.lines.offsets.character_offsets.code_unit_offsets(Encoding::UTF_16LE)
repo.columns.character_columns.code_unit_columns(Encoding::UTF_16LE)
repo.leading_comments.trailing_comments
fields = repo.fields
p [fields.keys, fields[:filepath].value, fields[:filepath].fields(loc)]
p [fields[:lines].fields(loc), fields[:columns].fields(loc), fields[:offsets].fields(loc)]
p [fields[:character_columns].fields(loc), fields[:character_offsets].fields(loc)]
p fields[:leading_comments].fields(loc)[:leading_comments].length
p fields[:trailing_comments].fields(loc)[:trailing_comments].length
columns = fields[:code_unit_columns]
offsets = fields[:code_unit_offsets]
p [columns.encoding.name, columns.repository.equal?(repo), columns.fields(loc)]
p [offsets.encoding.name, offsets.repository.equal?(repo), offsets.fields(loc)]
entry = node.save_location(repo)
p repo.entries.size
p [entry.filepath, entry.start_line, entry.end_line]
p [entry.start_offset, entry.end_offset, entry.start_column, entry.end_column]
p [entry.start_character_offset, entry.end_character_offset, entry.start_character_column, entry.end_character_column]
p [entry.start_code_units_offset, entry.end_code_units_offset, entry.start_code_units_column, entry.end_code_units_column]
p [entry.leading_comments.size, entry.trailing_comments.size, entry.comments.map { |comment| comment.slice }]
memory = Prism::Relocation.string(text).comments
p memory.source.result.success?
begin
  memory.filepath
rescue Prism::Relocation::Repository::ConfigurationError => error
  p error.class
end
begin
  Prism::Relocation::Source.new(text).result
rescue NotImplementedError => error
  p error.class
end
