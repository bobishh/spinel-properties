# targets: Rake::InvocationChain#append Rake::InvocationChain#member? Rake::InvocationChain#to_s Rake::InvocationChain.append Rake::InvocationChain::EmptyInvocationChain#append Rake::InvocationChain::EmptyInvocationChain#member? Rake::InvocationChain::EmptyInvocationChain#to_s Rake::LinkedList#== Rake::LinkedList#conj Rake::LinkedList#each Rake::LinkedList#empty? Rake::LinkedList#head Rake::LinkedList#inspect Rake::LinkedList#tail Rake::LinkedList#to_s Rake::LinkedList.cons Rake::LinkedList.empty Rake::LinkedList.make Rake::LinkedList::EmptyLinkedList#empty? Rake::LinkedList::EmptyLinkedList.cons Rake::Scope#path Rake::Scope#path_with_task_name Rake::Scope#trim Rake::Scope::EmptyScope#path Rake::Scope::EmptyScope#path_with_task_name
require "rake"
k=Rake::LinkedList
empty=k.empty
p [empty.empty?,k.make(1,2).to_s]
x=k.cons("a",empty)
p [x.head,x.tail.empty?,x.empty?,x==k.make("a"),x.conj("first").inspect]
x.each{|v|p v}
begin
  p Rake::LinkedList::EmptyLinkedList.cons("a",empty).to_s
rescue ArgumentError => e
  p e.class
end
s=Rake::Scope.empty
p [s.path,s.path_with_task_name("t")]
s=s.conj(:a).conj(:b)
p [s.path,s.path_with_task_name("t"),s.trim(1).path]
k=Rake::InvocationChain
chain=k::EMPTY
p [chain.member?("x"),chain.to_s]
x=chain.append("x")
p [x.to_s,x.member?("x"),x.member?("y"),x.append("y").to_s,k.append("y",x).to_s]
begin
 x.append("x")
rescue RuntimeError => e
 p e.class
end
