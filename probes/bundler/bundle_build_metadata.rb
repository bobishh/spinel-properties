# targets: Bundler::BuildMetadata.built_at Bundler::BuildMetadata.timestamp Bundler::BuildMetadata.to_h Bundler::BuildMetadata.git_commit_sha
require "bundler/build_metadata"
k = Bundler::BuildMetadata
k.instance_variable_set(:@built_at, "2024-02-29")
k.instance_variable_set(:@git_commit_sha, "fixture")
p [:cached, k.built_at, k.timestamp, k.git_commit_sha, k.to_h]
