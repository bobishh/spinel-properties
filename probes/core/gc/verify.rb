# targets: GC.verify_internal_consistency GC.verify_compaction_references
data=["keep", 1, [2, 3]]
p [:check,GC.verify_internal_consistency,data]
result=GC.verify_compaction_references
p [:verify,result.class,result.keys.sort,data]
