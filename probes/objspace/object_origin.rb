# targets: ObjectSpace.allocation_class_path ObjectSpace.allocation_generation ObjectSpace.allocation_method_id ObjectSpace.allocation_sourcefile ObjectSpace.allocation_sourceline
require "objspace"
x = Object.new
p [:untracked, ObjectSpace.allocation_class_path(x), ObjectSpace.allocation_generation(x), ObjectSpace.allocation_method_id(x), ObjectSpace.allocation_sourcefile(x), ObjectSpace.allocation_sourceline(x)]
