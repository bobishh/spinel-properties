# targets: Singleton.module_with_class_methods Singleton::SingletonClassMethods#_load Singleton::SingletonClassMethods#clone Singleton::SingletonClassMethods#instance Singleton::SingletonClassProperties#__init__ Singleton::SingletonClassProperties.extended Singleton::SingletonClassProperties.included Singleton::SingletonInstanceMethods#_dump Singleton::SingletonInstanceMethods#clone Singleton::SingletonInstanceMethods#dup RactorLocalSingleton.module_with_class_methods RactorLocalSingleton::RactorLocalSingletonClassMethods#instance
require "singleton"
class Once
 include Singleton
end
class Local
 include RactorLocalSingleton
end
p [Once.instance==Once.instance,Once.clone.instance==Once.instance,Local.instance==Local.instance]
p [Once.instance._dump(1),Once._load("").equal?(Once.instance)]
begin
 Once.instance.dup
rescue TypeError => e
 p e.class
end
begin
 Once.instance.clone
rescue TypeError => e
 p e.class
end
p [Singleton.module_with_class_methods.class,RactorLocalSingleton.module_with_class_methods.class]
p [Singleton.__init__(Once).class,Singleton::SingletonClassProperties.included(Class.new(Module)).class]
begin
 Singleton::SingletonClassProperties.extended(Module.new)
rescue TypeError,NoMethodError => e
 p e.class
end
