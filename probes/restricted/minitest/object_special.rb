# targets: Minitest::Assertions::UNDEFINED.inspect CSV::FieldsConverter::NO_QUOTED_FIELDS.[] MakeMakefile::STRING_OR_FAILED_FORMAT.%
require "rubygems"
require "minitest"
require "csv"
require "mkmf"
p Minitest::Assertions::UNDEFINED.inspect
fields = CSV::FieldsConverter::NO_QUOTED_FIELDS
p [fields[0], fields[-1], fields[9000]]
fmt = MakeMakefile::STRING_OR_FAILED_FORMAT
p [fmt % "ok", fmt % nil, fmt % false, fmt % 0]
