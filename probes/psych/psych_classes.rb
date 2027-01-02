# targets: Psych::ClassLoader#big_decimal Psych::ClassLoader#complex Psych::ClassLoader#data Psych::ClassLoader#date Psych::ClassLoader#date_time Psych::ClassLoader#exception Psych::ClassLoader#load Psych::ClassLoader#object Psych::ClassLoader#psych_omap Psych::ClassLoader#psych_set Psych::ClassLoader#range Psych::ClassLoader#rational Psych::ClassLoader#regexp Psych::ClassLoader#struct Psych::ClassLoader#symbol Psych::ClassLoader#symbolize Psych::ClassLoader::Restricted#symbolize
require "psych"
require "date"
require "bigdecimal"
loader = Psych::ClassLoader.new
p [:number, loader.big_decimal, loader.complex, loader.rational]
p [:calendar, loader.date, loader.date_time]
p [:collection, loader.psych_omap, loader.psych_set, loader.struct, loader.data, loader.range]
p [:core, loader.object, loader.exception, loader.regexp, loader.symbol]
p [:load, loader.load(""), loader.load("String"), loader.symbolize("abc")]
limited = Psych::ClassLoader::Restricted.new(["Symbol"], ["ok"])
p [:permitted, limited.symbolize("ok")]
begin
  p [:denied, limited.symbolize("other")]
rescue Psych::DisallowedClass => e
  p [:denied, e.class]
end
