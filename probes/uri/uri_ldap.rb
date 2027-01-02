# targets: URI::LDAP#attributes URI::LDAP#attributes= URI::LDAP#dn URI::LDAP#dn= URI::LDAP#extensions URI::LDAP#extensions= URI::LDAP#filter URI::LDAP#filter= URI::LDAP#hierarchical? URI::LDAP#scope URI::LDAP#scope= URI::LDAP.build
require "uri"
x = URI::LDAP.build(host: "directory.invalid", dn: "/dc=example")
p [:initial, x.dn, x.attributes, x.scope, x.filter, x.extensions, x.hierarchical?]
x.dn = "/dc=local"
x.attributes = "cn"
x.scope = "base"
x.filter = "(cn=test)"
x.extensions = "x-local"
p [:set, x.dn, x.attributes, x.scope, x.filter, x.extensions, x.to_s]
