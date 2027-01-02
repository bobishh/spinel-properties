# targets: RBS::Test::ArgumentsReturn.return RBS::Test::CallTrace.new RBS::Test::Tester#builder RBS::Test::Tester#env RBS::Test::Tester#factory RBS::Test::Tester#install! RBS::Test::Tester#instance_testers RBS::Test::Tester#new_key RBS::Test::Tester#singleton_testers RBS::Test::Tester#skip_method? RBS::Test::Tester#targets RBS::Test::Tester::MethodCallTester#builder RBS::Test::Tester::MethodCallTester#call RBS::Test::Tester::MethodCallTester#check RBS::Test::Tester::MethodCallTester#definition RBS::Test::Tester::MethodCallTester#env RBS::Test::Tester::MethodCallTester#format_method_name RBS::Test::Tester::MethodCallTester#kind RBS::Test::Tester::MethodCallTester#sample_size RBS::Test::Tester::MethodCallTester#self_class RBS::Test::Tester::MethodCallTester#unchecked_classes RBS::Test::Tester::TypeError#errors RBS::Test::TypeCheck#args RBS::Test::TypeCheck#builder RBS::Test::TypeCheck#class_class RBS::Test::TypeCheck#each_sample RBS::Test::TypeCheck#get_class RBS::Test::TypeCheck#instance_class RBS::Test::TypeCheck#is_double? RBS::Test::TypeCheck#keyword? RBS::Test::TypeCheck#method_call RBS::Test::TypeCheck#overloaded_call RBS::Test::TypeCheck#return RBS::Test::TypeCheck#sample_size RBS::Test::TypeCheck#self_class RBS::Test::TypeCheck#unchecked_classes RBS::Test::TypeCheck#value RBS::Test::TypeCheck#zip_args RBS::Test::TypeCheck#zip_keyword_args
require "rbs"
require "rbs/test"
class SampleText
  def count
    3
  end
end
path=Pathname("sig")
path.mkdir
(path+"sample.rbs").write("class SampleText\n  def count: () -> Integer\nend\n")
loader=RBS::EnvironmentLoader.new
loader.add(path:path)
env=RBS::Environment.from_loader(loader).resolve_type_names
t=RBS::Test::Tester.new(env:env)
name=t.factory.type_name("SampleText").absolute!
p [t.env==env,t.new_key(name,"spec").start_with?("spec")]
t.install!(SampleText,sample_size:10,unchecked_classes:[])
p [t.targets,t.singleton_testers.keys,t.instance_testers.keys,SampleText.new.count]
b=t.builder
d=b.build_instance(name)
method=d.methods[:count]
p t.skip_method?(name,method)
m=t.instance_testers.fetch(SampleText).first
p [m.self_class,m.builder==b,m.definition==d,m.kind,m.sample_size,m.unchecked_classes,m.env==env,m.format_method_name(:count)]
p RBS::Test::Tester::TypeError.new([]).errors
c=m.check
p [c.self_class,c.builder==b,c.instance_class,c.class_class,c.sample_size,c.unchecked_classes]
signature=method.method_types.first
call=RBS::Test::ArgumentsReturn.return(arguments:[],value:3)
trace=RBS::Test::CallTrace.new(method_name: :count,method_call:call,block_calls:[],block_given:false)
m.call(SampleText.new,trace)
p [c.method_call(:count,signature,trace,errors:[]),c.overloaded_call(method,:count,trace,errors:[])]
errors=RBS::Test::Errors
out=[]
c.args(:count,signature,signature.type,call,out,type_error:errors::ArgumentTypeError,argument_error:errors::ArgumentError)
c.return(:count,signature,signature.type,call,out,return_error:errors::ReturnTypeError)
p [out,c.zip_keyword_args({},signature.type){raise},c.zip_args([],signature.type){raise}]
p [c.keyword?({x:1}),c.keyword?({1=>2}),c.get_class(name),c.is_double?(1),c.value(2,signature.type.return_type),c.value("2",signature.type.return_type)]
c.each_sample([3]) { |v| p v }
