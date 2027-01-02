# targets: Bundler::Thor::Actions#behavior= Bundler::Thor::CoreExt::HashWithIndifferentAccess#[] Bundler.require_thor_actions Bundler::Thor::Actions.included Bundler::Thor::Actions::ClassMethods#add_runtime_options! Bundler::Thor::Actions::ClassMethods#source_root Bundler::Thor.option Bundler::Thor.options Bundler::Thor.exclusive Bundler::Thor.at_least_one Bundler::Thor.method_exclusive Bundler::Thor.method_at_least_one Bundler::Thor::Actions#source_paths Bundler::Thor::Actions::ClassMethods#source_paths_for_search Bundler::Thor::Actions::ClassMethods#source_paths Bundler::Thor::Actions#behavior Bundler::Thor::Actions#destination_root Bundler::Thor::Actions#find_in_source_paths Bundler::Thor::Actions#relative_to_original_destination_root Bundler::Thor::Actions#copy_file Bundler::Thor::Actions#create_file Bundler::Thor::Actions::EmptyDirectory#base Bundler::Thor::Actions#action Bundler::Thor::Actions::CreateFile#invoke! Bundler::Thor::Actions::EmptyDirectory#exists? Bundler::Thor::Actions::EmptyDirectory#destination Bundler::Thor::Actions::EmptyDirectory#config Bundler::Thor::Actions::CreateFile#render Bundler::Thor::Actions::CreateFile#data Bundler::Thor::Actions::EmptyDirectory#relative_destination Bundler::Thor::Actions::EmptyDirectory#given_destination Bundler::Thor::Actions#get Bundler::Thor::Actions#apply Bundler::Thor::Actions#template Bundler::Thor::Actions::CapturableERB#set_eoutvar Bundler::Thor::Actions#directory Bundler::Thor::Actions::Directory#invoke! Bundler::Thor::Actions#empty_directory Bundler::Thor::Actions::EmptyDirectory#invoke! Bundler::Thor::Actions::Directory#source Bundler::Thor::Actions#add_file Bundler::Thor::Actions#inject_into_class Bundler::Thor::Actions#insert_into_file Bundler::Thor::Actions::InjectIntoFile#invoke! Bundler::Thor::Actions::InjectIntoFile#replacement Bundler::Thor::Actions::InjectIntoFile#flag Bundler::Thor::Actions#inject_into_module Bundler::Thor::Actions#comment_lines Bundler::Thor::Actions#gsub_file Bundler::Thor::Actions#uncomment_lines Bundler::Thor::Actions#gsub_file! Bundler::Thor::Actions#inject_into_file Bundler::Thor::Actions#append_file Bundler::Thor::Actions#append_to_file Bundler::Thor::Actions#prepend_file Bundler::Thor::Actions#prepend_to_file Bundler::Thor::Actions#chmod Bundler::Thor::Actions#create_link Bundler::Thor::Actions::CreateLink#invoke! Bundler::Thor::Actions::CreateLink#exists? Bundler::Thor::Actions::CreateLink#data Bundler::Thor::Actions#add_link Bundler::Thor::Actions#link_file Bundler::Thor::Actions#inside Bundler::Thor::Actions#in_root Bundler::Thor::Actions::CreateFile#identical? Bundler::Thor::Actions::CreateLink#identical? Bundler::Thor::Actions::InjectIntoFile#behavior Bundler::Thor::Actions::InjectIntoFile#revoke! Bundler::Thor::Actions::Directory#revoke! Bundler::Thor::Actions::EmptyDirectory#revoke! Bundler::Thor::Actions#remove_file Bundler::Thor::Actions#remove_dir Bundler::Thor::Actions#run Bundler::Thor::Actions#run_ruby_script Bundler::Thor::Actions#thor
require "rubygems"
require "bundler"
require "bundler/vendored_thor"
Bundler.require_thor_actions
ENV["THOR_COLUMNS"] = "70"
Dir.mkdir("fixtures")
Dir.mkdir("fixtures/tree")
Dir.mkdir("generated")
File.write("fixtures/text", "letters\n")
File.write("fixtures/tree/child", "nested\n")
File.write("fixtures/greet.tt", "answer = <%= 6 * 7 %>\n")
File.write("fixtures/actions.rb", 'create_file("via_recipe", "demo")')
class Templates < Bundler::Thor
  include Bundler::Thor::Actions
  add_runtime_options!
  source_root File.expand_path("fixtures")
  desc "render","Create files"
  option :color,type: :string
  options plain: :boolean, theme: :string
  exclusive :plain, :color
  at_least_one :plain, :color
  method_exclusive :theme, :plain
  method_at_least_one :theme, :color
  def render
    puts "rendering"
  end
end
klass = Bundler::Thor::Actions
obj = Templates.new([], {quiet: true},destination_root: File.expand_path("generated"))
p [obj.source_paths.size,obj.behavior,File.basename(obj.destination_root),File.basename(obj.find_in_source_paths("text"))]
obj.copy_file("text", "sample")
obj.get("text","duplicate")
obj.apply("actions.rb",verbose: false)
obj.template("greet.tt")
obj.directory("tree","sub")
obj.empty_directory("assets")
obj.add_file("code.rb", "module Test\nclass Example\nend\nend\n")
obj.inject_into_class("code.rb","Example","  VALUE = 1\n")
obj.inject_into_module("code.rb","Test","  SIZE = 2\n")
obj.comment_lines("code.rb",/VALUE/)
obj.uncomment_lines("code.rb",/VALUE/)
obj.gsub_file!("code.rb",/SIZE/,"WIDTH")
obj.gsub_file("code.rb",/WIDTH/,"HEIGHT")
obj.insert_into_file("sample","tag ",before: "letters")
obj.inject_into_file("sample","!",after: "letters")
obj.append_file("sample","after\n")
obj.append_to_file("sample","last\n")
obj.prepend_file("sample","before\n")
obj.prepend_to_file("sample","first\n")
obj.chmod("sample",0600)
obj.create_link("copy","sample")
obj.add_link("alias","sample")
obj.link_file("text","shortcut")
obj.inside("assets") { obj.create_file("icon","tag"); obj.in_root { p File.read("sample") } }
f = klass::CreateFile.new(obj,"sample",File.read("generated/sample"))
l = klass::CreateLink.new(obj,"copy","sample")
p [f.base == obj,f.config.class.name,f.data.size,f.exists?,f.identical?,f.given_destination,File.basename(f.destination),l.data,l.exists?,l.identical?]
p [File.read("generated/code.rb"), File.read("generated/greet"), File.read("generated/shortcut"),File.read("generated/sub/child")]
inj = klass::InjectIntoFile.new(obj,"sample","word",before: "last")
inj.invoke!
p [inj.behavior,inj.flag.to_s,inj.replacement]
inj.revoke!
obj.behavior = :revoke
obj.directory("tree","sub")
obj.behavior = :invoke
obj.remove_file("sample")
obj.remove_dir("assets")
p Dir.children("generated").sort
dry = Templates.new([], {pretend: true},destination_root: File.expand_path("generated"))
raise unless dry.options[:pretend]
dry.run("preview --help") # outcome=pretend
dry.run_ruby_script("preview.rb") # outcome=pretend
dry.thor(:list,all: true) # outcome=pretend
