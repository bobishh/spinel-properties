# targets: Rake::TestTask#define Rake::TestTask#deps Rake::TestTask#deps= Rake::TestTask#description= Rake::TestTask#libs= Rake::TestTask#loader= Rake::TestTask#name= Rake::TestTask#options= Rake::TestTask#pattern= Rake::TestTask#ruby_opts= Rake::TestTask#test_files= Rake::TestTask#verbose= Rake::TestTask#warning= Rake::TestTask#name Rake::TestTask#description Rake::TestTask#loader Rake::TestTask#libs Rake::TestTask#options Rake::TestTask#pattern Rake::TestTask#ruby_opts Rake::TestTask#verbose Rake::TestTask#warning Rake::TestTask#lib_path Rake::TestTask#file_list Rake::TestTask#file_list_string Rake::TestTask#option_list Rake::TestTask#ruby_opts_string Rake::TestTask#ruby_version Rake::TestTask#run_code Rake::PackageTask#init Rake::PackageTask#name= Rake::PackageTask#version= Rake::PackageTask#need_tar= Rake::PackageTask#need_tar_bz2= Rake::PackageTask#need_tar_gz= Rake::PackageTask#need_tar_xz= Rake::PackageTask#need_zip= Rake::PackageTask#package_dir= Rake::PackageTask#package_files= Rake::PackageTask#tar_command= Rake::PackageTask#zip_command= Rake::PackageTask#without_parent_dir= Rake::PackageTask#define Rake::PackageTask#need_tar Rake::PackageTask#tgz_file Rake::PackageTask#package_name Rake::PackageTask#need_tar_gz Rake::PackageTask#tar_gz_file Rake::PackageTask#need_tar_bz2 Rake::PackageTask#tar_bz2_file Rake::PackageTask#need_tar_xz Rake::PackageTask#tar_xz_file Rake::PackageTask#package_dir Rake::PackageTask#package_dir_path Rake::PackageTask#package_files Rake::PackageTask#need_zip Rake::PackageTask#zip_file Rake::PackageTask#name Rake::PackageTask#version Rake::FileList#shelljoin Rake::PackageTask#tar_command Rake::PackageTask#zip_command Rake::PackageTask#without_parent_dir Rake::PackageTask#target_dir Rake::PackageTask#working_dir
require "rubygems"
require "shellwords"
require "rake"
require "rake/testtask"
require "rake/packagetask"
t = Rake::TestTask.new(:unit)
t.deps = [:prepare]
t.description = "Run package tests"
t.libs = %w[lib support]
t.loader = :direct
t.name = :unit2
t.options = "--verbose"
t.pattern = "spec/**/*_test.rb"
t.ruby_opts = ["-rjson"]
t.test_files = ["sample.rb", "file space.rb"]
t.verbose = true
t.warning = false
t.define
p [t.name,t.description,t.deps,t.loader,t.libs,t.options,t.pattern,t.ruby_opts,t.verbose,t.warning]
p [t.lib_path,t.file_list,t.file_list_string,t.option_list,t.ruby_opts_string,t.ruby_version.start_with?("4."),t.run_code]
a = Rake::PackageTask.new
a.init("kit", "1")
a.name = "mini"
a.version = "1.1"
a.need_tar = true
a.need_tar_bz2 = false
a.need_tar_gz = true
a.need_tar_xz = true
a.need_zip = true
a.package_dir = "artifacts"
a.package_files = Rake::FileList["lib/item.rb","other file.txt"]
a.tar_command = "gtar"
a.zip_command = "zip"
a.without_parent_dir = true
a.define
p [a.name,a.version,a.need_tar,a.need_tar_bz2,a.need_tar_gz,a.need_tar_xz,a.need_zip,a.package_dir,a.package_files.shelljoin,a.tar_command,a.zip_command,a.without_parent_dir]
p [a.package_name,a.package_dir_path,a.tar_bz2_file,a.tar_gz_file,a.tar_xz_file,a.tgz_file,a.zip_file,a.target_dir,a.working_dir]
p Rake::Task[:package].prerequisites
