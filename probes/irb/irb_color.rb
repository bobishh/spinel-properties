# targets: IRB::Color.clear IRB::Color.colorable? IRB::Color.colorize IRB::Color.colorize_code IRB::Color.inspect_colorable? IRB::ColorPrinter#pp IRB::ColorPrinter#text IRB::ColorPrinter.pp
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
require "irb/color_printer"
k = IRB::Color
p [:available, k.colorable?, k.inspect_colorable?([1,nil])]
p [:render, k.colorize("x", [:RED], colorable: true), k.colorize_code("x = 1", colorable: false), k.clear(colorable: false)]
out = +""
IRB::ColorPrinter.pp([nil,"x"], out, 5, colorize: false)
printer = IRB::ColorPrinter.new(out, 30, colorize: false)
printer.text("prefix")
printer.pp("x")
printer.flush
p [:print, out]
