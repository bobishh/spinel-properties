# targets: OpenSSL::Buffering#each
require "openssl"

class RecordBatch
  include OpenSSL::Buffering
  def initialize
    @records = ["red", "blue"]
  end

  def gets(separator)
    line = @records.shift
    line && line + separator
  end
end

batch = RecordBatch.new
records = []
batch.each("|") { |record| records << record }
p records
