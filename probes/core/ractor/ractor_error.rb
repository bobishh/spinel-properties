# targets: Ractor::RemoteError#ractor
e = Ractor::RemoteError.new("isolated")
p [:unassociated, e.ractor, e.dup.ractor]
