# targets: Bundler::FileUtils::Entry_#chown
require "bundler"
require "bundler/vendor/fileutils/lib/fileutils"
require "tmpdir"
# Inspect routing without handing ownership operations to the OS.
def File.chown(uid, gid, path)
  [:regular, uid, gid, File.basename(path)]
end
def File.lchown(uid, gid, path)
  [:link, uid, gid, File.basename(path)]
end
Dir.mktmpdir do |dir|
  path = File.join(dir, "sample")
  File.write(path, "")
  entry = Bundler::FileUtils.const_get(:Entry_).new(path)
  p entry.chown(nil, nil)
end
