# targets: Bundler::FileUtils.collect_method Bundler::FileUtils.commands Bundler::FileUtils.have_option? Bundler::FileUtils.options Bundler::FileUtils.options_of
require "bundler"
u=Bundler::FileUtils
p [u.commands.include?("cp"),u.options.include?("force"),u.options_of(:cp).map(&:to_s).sort]
p [u.have_option?(:cp,:preserve),u.have_option?(:cp,:force),u.collect_method(:preserve).map(&:to_s).sort]
