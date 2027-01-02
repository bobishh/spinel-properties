# targets: ACL#allow_addr? ACL#allow_socket? ACL#install_list ACL::ACLEntry#match ACL::ACLList#add ACL::ACLList#match DRb.const_missing DRb::DRbObservable#notify_observers DRb::GW#[] DRb::GW#[]= DRb::GWIdConv#to_obj DRb::TimerIdConv#to_id DRb::TimerIdConv#to_obj DRb::TimerIdConv::TimerHolder2#add DRb::TimerIdConv::TimerHolder2#fetch Forwardable._compile_method Forwardable._valid_method? Matrix::EigenvalueDecomposition#d Matrix::EigenvalueDecomposition#eigenvalue_matrix Matrix::EigenvalueDecomposition#eigenvalues Matrix::EigenvalueDecomposition#eigenvector_matrix Matrix::EigenvalueDecomposition#eigenvector_matrix_inv Matrix::EigenvalueDecomposition#eigenvectors Matrix::EigenvalueDecomposition#to_a Matrix::EigenvalueDecomposition#to_ary Matrix::EigenvalueDecomposition#v Matrix::EigenvalueDecomposition#v_inv Matrix::LUPDecomposition#det Matrix::LUPDecomposition#determinant Matrix::LUPDecomposition#l Matrix::LUPDecomposition#p Matrix::LUPDecomposition#pivots Matrix::LUPDecomposition#singular? Matrix::LUPDecomposition#solve Matrix::LUPDecomposition#to_a Matrix::LUPDecomposition#to_ary Matrix::LUPDecomposition#u SyntaxSuggest::RipperErrors#call SyntaxSuggest::RipperErrors#compile_error SyntaxSuggest::RipperErrors#errors SyntaxSuggest::RipperErrors#on_alias_error SyntaxSuggest::RipperErrors#on_assign_error SyntaxSuggest::RipperErrors#on_class_name_error SyntaxSuggest::RipperErrors#on_param_error SyntaxSuggest::RipperErrors#on_parse_error
require "rubygems"
require "matrix"
require "forwardable"
require "forwardable/impl"
require "ripper"
require "syntax_suggest/ripper_errors"
require "drb/acl"
require "drb/gw"
require "drb/observer"
require "drb/timeridconv"
require "drb/weakidconv"
[Matrix[[3,1],[1,3]], Matrix[[1,2],[2,4]]].each do |matrix|
  d = Matrix::EigenvalueDecomposition.new(matrix)
  p [d.eigenvalues,d.eigenvectors.map(&:size),d.d == d.eigenvalue_matrix,d.v == d.eigenvector_matrix,d.v_inv == d.eigenvector_matrix_inv,d.to_a == d.to_ary]
  lu = Matrix::LUPDecomposition.new(matrix)
  p [lu.det,lu.determinant,lu.l * lu.u == lu.p * matrix,lu.pivots,lu.singular?,lu.to_a == lu.to_ary]
  begin
    p lu.solve(Vector[4,4])
  rescue ExceptionForMatrix::ErrNotRegular => e
    p e.class
  end
end
p [Forwardable._valid_method?("fetch"),Forwardable._valid_method?("not a method")]
triple = Forwardable._compile_method("->(x) { x * 3 }","sample.rb",1)
p [triple.call(4),triple.call(0)]
errors = SyntaxSuggest::RipperErrors.new("def foo(").call
p errors.errors
errors.on_parse_error("bad expression")
errors.on_alias_error("bad alias")
errors.on_assign_error("bad assignment")
errors.on_class_name_error("bad class")
errors.on_param_error("bad parameter")
errors.compile_error("compile failure")
p [errors.call.errors,SyntaxSuggest::RipperErrors.new("x=1").call.errors]
allow = ["AF_INET",1234,"one.example.invalid","192.0.2.1"]
deny = ["AF_INET",1234,"other.invalid","198.51.100.3"]
acl = ACL.new
acl.install_list(%w[deny all allow 192.0.2.0/24])
list = ACL::ACLList.new
list.add("*.example.invalid")
entry = ACL::ACLEntry.new("192.0.2.1")
[allow,deny].each do |address|
  p [acl.allow_addr?(address),list.match(address),entry.match(address)]
  p acl.allow_socket?(Struct.new(:peeraddr).new(address)) # outcome: double
end
gateway = DRb::GW.new
gateway[:local] = "local"
p [gateway[:local],gateway[:missing]]
reference = DRb::GWIdConv.new.to_obj([:DRbObject,"druby://example.invalid:9999",1])
p reference.__drburi
subject = Object.new.extend(DRb::DRbObservable)
values=[]
subject.add_observer(values,:push)
subject.changed
subject.notify_observers(3)
subject.notify_observers(4)
p values
holder = DRb::TimerIdConv::TimerHolder2.new
p holder.fetch(holder.add("stored"))
conv = DRb::TimerIdConv.new
p conv.to_obj(conv.to_id("item"))
p DRb.const_missing(:WeakIdConv).name
