# targets: Bundler::BundlerError.status_code Bundler::BundlerError.all_errors
require "bundler/errors"
k = Bundler::BundlerError
class MyFixtureError < Bundler::BundlerError; end
class DuplicateFixtureError < Bundler::BundlerError; end
begin
  MyFixtureError.status_code(801)
  p [:added, MyFixtureError.new.status_code, k.all_errors[MyFixtureError]]
  DuplicateFixtureError.status_code(801)
rescue ArgumentError => e
  p [:duplicate, e.class, k.all_errors.key?(DuplicateFixtureError)]
ensure
  k.all_errors.delete(MyFixtureError)
  k.all_errors.delete(DuplicateFixtureError)
end
