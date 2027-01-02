# targets: RDoc::RDoc#error RDoc::RDoc#generator= RDoc::RDoc#handle_pipe RDoc::RDoc.add_generator RDoc::RubyGemsHook#delete_legacy_args RDoc::RubyGemsHook#document RDoc::RubyGemsHook#force RDoc::RubyGemsHook#force= RDoc::RubyGemsHook#generate RDoc::RubyGemsHook#generate_rdoc RDoc::RubyGemsHook#generate_rdoc= RDoc::RubyGemsHook#generate_ri RDoc::RubyGemsHook#generate_ri= RDoc::RubyGemsHook#new_rdoc RDoc::RubyGemsHook#rdoc_installed? RDoc::RubyGemsHook#remove RDoc::RubyGemsHook#ri_installed? RDoc::RubyGemsHook#setup RDoc::RubyGemsHook.generate RDoc::RubyGemsHook.load_rdoc RDoc::RubyGemsHook.rdoc_version RDoc::RubyGemsHook.remove RDoc::RubygemsHook#force RDoc::RubygemsHook#force= RDoc::RubygemsHook#generate RDoc::RubygemsHook#generate_rdoc RDoc::RubygemsHook#generate_rdoc= RDoc::RubygemsHook#generate_ri RDoc::RubygemsHook#generate_ri= RDoc::RubygemsHook#rdoc_installed? RDoc::RubygemsHook#remove RDoc::RubygemsHook#ri_installed? RDoc::RubygemsHook.default_gem? RDoc::RubygemsHook.generation_hook RDoc::RubygemsHook.load_rdoc RDoc::RubygemsHook.rdoc_version
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/rubygems_hook"
require "stringio"
class LocalSpec
  def base_dir = File.expand_path("fixture")
  def doc_dir(*relative) = File.join(base_dir,"doc",*relative)
  def full_gem_path = base_dir
  def full_name = "example-1.0"
  def default_gem? = false
  def rdoc_options = ["--quiet"]
  def source_paths = ["sample.rb"]
  def extra_rdoc_files = []
end
spec = LocalSpec.new
Dir.mkdir("fixture")
File.write("fixture/sample.rb","# Test library\nclass Sample\nend\n")
installer = Struct.new(:document,:spec).new([],spec)
main = RDoc::RubyGemsHook
compat = RDoc::RubygemsHook
p compat.default_gem?
[main,compat].each do |type|
  type.load_rdoc
  h = type.new(spec)
  h.force = true # outcome: double
  h.generate_rdoc = false # outcome: double
  h.generate_ri = true # outcome: double
  p [type.rdoc_version.to_s,h.force,h.generate_rdoc,h.generate_ri,h.ri_installed?,h.rdoc_installed?] # outcome: double
  if type == main
    h.setup # outcome: double
    args = ["--inline-source","--quiet","-p"]
    h.delete_legacy_args(args)
    p [args,h.new_rdoc.class.name]
  end
  h.generate # outcome: double
  if type == main
    o = RDoc::Options.new
    o.parse(%w[--quiet])
    h.document("ri",o,spec.doc_dir("extra")) # outcome: double
  end
  p [h.ri_installed?,h.rdoc_installed?]
  h.remove # outcome: double
  p h.ri_installed?
end
main.generate(installer,[spec]) # outcome: double
compat.generation_hook(installer,[spec]) # outcome: double
main.remove(installer) # outcome: double
p [File.directory?(spec.doc_dir("extra")),File.exist?("fixture/sample.rb")]
RDoc::RDoc.add_generator(RDoc::Generator::RI)
rd = RDoc::RDoc.new
rd.options = RDoc::Options.new
rd.store = RDoc::Store.new(rd.options)
rd.generator = RDoc::Generator::RI.new(rd.store,rd.options)
begin
  rd.error("invalid options") # outcome: rdoc_error
rescue RDoc::Error => e
  p e.message
end
begin
  input = $stdin
  $stdin = StringIO.new("= Heading\n\nText\n")
  rd.handle_pipe # outcome: double
ensure
  $stdin = input
end
