# targets: IRB::Pager.page IRB::Pager.page_content IRB::Pager.page_with_preview IRB::Pager.should_page? IRB::Pager.take_first_page IRB::Pager::PageOverflowIO#<< IRB::Pager::PageOverflowIO#first_page_lines IRB::Pager::PageOverflowIO#multipage? IRB::Pager::PageOverflowIO#print IRB::Pager::PageOverflowIO#puts IRB::Pager::PageOverflowIO#string IRB::Pager::PageOverflowIO#write
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
m = IRB::Pager
p m.should_page?
m.page { |out| out.puts "header" }
m.page_content("line")
m.page_with_preview(20, 4, ->(text, flag) { [text, flag].inspect }) { |out| out << "short" }
p m.take_first_page(4, 1) { |out| out.puts("ab\ncd") }
x = m::PageOverflowIO.new(5, 2, ->(lines) { p [:overflow, lines] })
x.print("abc")
x.puts("d")
p [x.multipage?, x.first_page_lines, x.string]
x << "12345\n"
x.write("xyz")
p [x.multipage?, x.first_page_lines, x.string]
