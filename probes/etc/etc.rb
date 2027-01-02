# targets: Etc.nprocessors Etc.sysconf Etc.confstr Etc.sysconfdir Etc.systmpdir Etc.uname
require "etc"
p [Etc.nprocessors>0,Etc.sysconf(Etc::SC_PAGESIZE)>0,Etc.confstr(Etc::CS_PATH).is_a?(String)]
p [Etc.sysconfdir.is_a?(String),Etc.systmpdir.is_a?(String),Etc.uname.keys.sort]
