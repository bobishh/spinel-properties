# targets: IRB::Command::Ls#class_method_map IRB::Command::Ls#dump_methods IRB::Command::Ls#evaluate IRB::Command::Ls#execute
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
File.write("case.txt", "1 + 2\n")
io = IRB::FileInputMethod.new("case.txt")
ws = IRB::WorkSpace.new(binding)
session = IRB::Irb.new(ws, io)
c = session.context
IRB.conf[:MAIN_CONTEXT] = c
class ListedObject
  def listed_property
    3
  end
end
ls = IRB::Command::Ls.new(c)
p [ls.evaluate("1+2"), ls.class_method_map([ListedObject, ListedObject], [])]
ls.execute("ListedObject -g listed_property")
class MethodList
  def dump(name, methods)
    p [name, methods] if methods.include?(:listed_property)
  end
end
ls.dump_methods(MethodList.new, ListedObject, ListedObject.new)
