# targets: OpenSSL::X509::Name#hash OpenSSL::X509::Name#hash_old OpenSSL::Marshal#_dump OpenSSL::Marshal.included OpenSSL::Marshal::ClassMethods#_load
require "openssl"

class DisplayName
  include OpenSSL::Marshal
  attr_reader :name

  def initialize(der)
    @name = OpenSSL::X509::Name.new(der)
  end

  def to_der
    @name.to_der
  end
end

name = OpenSSL::X509::Name.parse("/O=Gallery/CN=Maple")
view = DisplayName.new(name.to_der)
encoded = view._dump(0)
copy = DisplayName._load(encoded).name
p [copy.to_a, encoded == name.to_der, name.hash == copy.hash, name.hash_old == copy.hash_old]
