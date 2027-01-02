# targets: Digest::Instance#<< Digest::Instance#block_length Digest::Instance#digest_length Digest::Instance#reset Digest::Instance#update
require "digest"
class Interface
 include Digest::Instance
end
x=Interface.new
begin; x << ""; rescue NotImplementedError,RuntimeError => e; p e.class; end
begin; x.block_length; rescue NotImplementedError,RuntimeError => e; p e.class; end
begin; x.digest_length; rescue NotImplementedError,RuntimeError => e; p e.class; end
begin; x.reset; rescue NotImplementedError,RuntimeError => e; p e.class; end
begin; x.update("a"); rescue NotImplementedError,RuntimeError => e; p e.class; end
