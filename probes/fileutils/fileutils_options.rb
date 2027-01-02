# targets: FileUtils.collect_method FileUtils.commands FileUtils.have_option? FileUtils.options FileUtils.options_of
require "fileutils"
u=FileUtils
p [u.commands.include?("cp"),u.options.include?("force"),u.options_of(:cp).map(&:to_s).sort]
p [u.have_option?(:cp,:preserve),u.have_option?(:cp,:force),u.collect_method(:preserve).map(&:to_s).sort]
