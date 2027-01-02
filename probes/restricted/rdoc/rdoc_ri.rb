# targets: RDoc::RI::Driver#add_also_in RDoc::RI::Driver#add_class RDoc::RI::Driver#add_extends RDoc::RI::Driver#add_extension_modules RDoc::RI::Driver#add_extension_modules_multiple RDoc::RI::Driver#add_extension_modules_single RDoc::RI::Driver#add_from RDoc::RI::Driver#add_includes RDoc::RI::Driver#add_method RDoc::RI::Driver#add_method_documentation RDoc::RI::Driver#add_method_list RDoc::RI::Driver#ancestors_of RDoc::RI::Driver#check_did_you_mean RDoc::RI::Driver#class_cache RDoc::RI::Driver#class_document RDoc::RI::Driver#class_document_comment RDoc::RI::Driver#class_document_constants RDoc::RI::Driver#classes RDoc::RI::Driver#classes_and_includes_and_extends_for RDoc::RI::Driver#complete RDoc::RI::Driver#complete_klass RDoc::RI::Driver#complete_method RDoc::RI::Driver#display RDoc::RI::Driver#display_class RDoc::RI::Driver#display_method RDoc::RI::Driver#display_name RDoc::RI::Driver#display_names RDoc::RI::Driver#display_page RDoc::RI::Driver#display_page_list RDoc::RI::Driver#expand_class RDoc::RI::Driver#expand_name RDoc::RI::Driver#expand_rdoc_refs_at_the_bottom RDoc::RI::Driver#filter_methods RDoc::RI::Driver#find_methods RDoc::RI::Driver#find_store RDoc::RI::Driver#formatter RDoc::RI::Driver#list_known_classes RDoc::RI::Driver#list_methods_matching RDoc::RI::Driver#load_method RDoc::RI::Driver#load_methods_matching RDoc::RI::Driver#lookup_method RDoc::RI::Driver#method_document RDoc::RI::Driver#method_type RDoc::RI::Driver#name_regexp RDoc::RI::Driver#page RDoc::RI::Driver#paging? RDoc::RI::Driver#parse_name RDoc::RI::Driver#render_class RDoc::RI::Driver#render_method RDoc::RI::Driver#render_method_arguments RDoc::RI::Driver#render_method_comment RDoc::RI::Driver#render_method_superclass RDoc::RI::Driver#run RDoc::RI::Driver#setup_pager RDoc::RI::Driver#show_all RDoc::RI::Driver#show_all= RDoc::RI::Driver#stores RDoc::RI::Driver#stores= RDoc::RI::Driver#use_stdout RDoc::RI::Driver#use_stdout= RDoc::RI::Driver.default_options RDoc::RI::Driver.dump RDoc::RI::Driver.process_args RDoc::RI::Driver.run RDoc::RI::Driver::NotFoundError#message RDoc::RI::Driver::NotFoundError#name RDoc::RI::Paths.each RDoc::RI::Paths.gem_dir RDoc::RI::Paths.gemdirs RDoc::RI::Paths.home_dir RDoc::RI::Paths.path RDoc::RI::Paths.raw_path RDoc::RI::Paths.site_dir RDoc::RI::Paths.system_dir RDoc::RI::Task#clobber_task_description RDoc::RI::Task#defaults RDoc::RI::Task#rdoc_task_description RDoc::RI::Task#rerdoc_task_description RDoc::Task#before_running_rdoc RDoc::Task#check_names RDoc::Task#clobber_task_description RDoc::Task#coverage_task_description RDoc::Task#defaults RDoc::Task#define RDoc::Task#external RDoc::Task#external= RDoc::Task#generator RDoc::Task#generator= RDoc::Task#inline_source RDoc::Task#inline_source= RDoc::Task#main RDoc::Task#main= RDoc::Task#markup RDoc::Task#markup= RDoc::Task#name RDoc::Task#name= RDoc::Task#option_list RDoc::Task#options RDoc::Task#options= RDoc::Task#rdoc_dir RDoc::Task#rdoc_dir= RDoc::Task#rdoc_files RDoc::Task#rdoc_files= RDoc::Task#rdoc_task_description RDoc::Task#rerdoc_task_description RDoc::Task#template RDoc::Task#template= RDoc::Task#title RDoc::Task#title=
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/ri/driver"
require "rdoc/ri/paths"
require "rdoc/ri/task"
require "stringio"
File.write("shape.rb", <<~'RUBY')
  # Shape operations.
  module Resize
  end
  # Named units.
  module Units
  end
  # A side length.
  class Shape
    include Resize
    include Units
    extend Units
    # Default side
    SIDE = 2
    # Multiply a side.
    def scale(factor)
      SIDE * factor
    end
  end
RUBY
File.write("guide.rdoc","= Shapes\n\nScaling an object\n")
rd = RDoc::RDoc.new
rd.document(%w[--quiet --format ri --op local shape.rb guide.rdoc])
paths = RDoc::RI::Paths
p [paths.each(false,false,false,false,"local").to_a,paths.path(false,false,false,false,"local"),paths.raw_path(false,false,false,false,"local")]
p [paths.home_dir.nil?,File.basename(paths.system_dir),File.basename(paths.site_dir),File.basename(paths.gem_dir("rdoc",RDoc::VERSION)),paths.gemdirs(:all).empty?]
driver = RDoc::RI::Driver
args = %w[--no-standard-docs --doc-dir=local --no-pager --list]
p [driver.default_options[:width],driver.process_args(args.dup)[:use_stdout]]
driver.run(args.dup)
ri = driver.new(driver.process_args(args.dup))
store = RDoc::Store.new(rd.options,path:"local",type: :site)
store.load_cache
ri.stores = [store]
ri.use_stdout = true
ri.show_all = true
p [ri.show_all,ri.use_stdout,ri.stores.size,ri.classes.keys.sort,ri.class_cache,ri.check_did_you_mean,ri.setup_pager,ri.paging?]
ri.page { |io| p io.equal?($stdout) }
ri.run
p [ri.class.name,ri.formatter(StringIO.new).class.name,ri.ancestors_of("Shape"),ri.complete("Sh"),ri.list_methods_matching("Shape#s")]
completions=[]
ri.complete_klass("Shape","Shape",nil,nil,completions)
ri.complete_method("Shape#s","Shape","#",completions)
p completions
name = "Shape#scale"
p [ri.expand_class("Sh"),ri.expand_name("Sh#scale"),ri.find_store("site"),ri.parse_name(name),ri.name_regexp(name).match?(name),ri.method_type("#")]
ri.find_methods(name) { |s,klass,ancestor,types,meth| p [s.source,klass,ancestor,types,meth] }
method = ri.load_method(store,:instance_methods,"Shape","#","scale")
matches = ri.load_methods_matching(name)
filtered = ri.filter_methods(matches,name)
p [method.name,ri.lookup_method(name).size,filtered.size]
found,classes,includes,extensions = ri.classes_and_includes_and_extends_for("Shape")
klass = classes.first
out = ri.class_document("Shape",found,classes,includes,extensions)
ri.add_class(out,"Shape",classes)
ri.add_from(out,store)
ri.add_also_in(out,[store])
ri.add_extends(out,extensions)
ri.add_includes(out,includes)
ri.add_extension_modules(out,"Includes",includes)
ri.add_extension_modules_single(out,store,klass.includes.first)
ri.add_extension_modules_multiple(out,store,klass.includes)
ri.add_method(out,name)
ri.add_method_documentation(out,klass)
ri.add_method_list(out,["scale"],"Operations")
ri.class_document_comment(out,klass.comment.parse)
ri.class_document_constants(out,klass)
ri.render_class(out,store,klass,[])
ri.method_document(out,name,filtered)
ri.render_method(out,store,method,name)
ri.render_method_arguments(out,method.arglists)
ri.render_method_comment(out,method)
ri.render_method_superclass(out,method)
ri.expand_rdoc_refs_at_the_bottom(out)
p out.parts.length
ri.display(RDoc::Markup::Document.new(RDoc::Markup::Paragraph.new("Info")))
ri.display_class("Shape")
ri.display_method(name)
ri.display_name(name)
ri.display_names(["Sh"])
ri.display_page("site:guide.rdoc")
ri.display_page_list(store)
ri.list_known_classes(["Shape"])
begin
  ri.lookup_method("Shape#missing")
rescue driver::NotFoundError => e
  p [e.name,e.message.include?("missing")]
end
File.binwrite("demo.ri",Marshal.dump(["shape","guide"]))
driver.dump("demo.ri")

[RDoc::Task,RDoc::RI::Task].each do |type|
  task = type.new
  task.defaults
  task.name = type == RDoc::Task ? :guide : :lookup
  task.rdoc_dir = task.name.to_s
  task.markup = "rdoc"
  task.title = "Shape"
  task.template = "darkfish"
  task.generator = "darkfish"
  task.main = "guide.rdoc"
  task.options = ["--quiet"]
  task.rdoc_files = Rake::FileList["shape.rb"]
  task.inline_source = true
  task.external = false
  task.before_running_rdoc { |job| job.title = "Shape" }
  task.define
  p [task.name,task.rdoc_dir,task.markup,task.title,task.template,task.generator,task.main,task.options,task.rdoc_files.to_a,task.inline_source,task.external,task.option_list]
  p [task.clobber_task_description,task.coverage_task_description,task.rdoc_task_description,task.rerdoc_task_description]
  begin
    task.check_names(unexpected: :name) # outcome: argument_error
  rescue ArgumentError => e
    p e.message
  end
end
