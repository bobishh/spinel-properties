# targets: OpenSSL::SSL::SSLContext#session_id_context OpenSSL::SSL::SSLContext#session_id_context= OpenSSL::SSL::SSLContext#session_cache_mode OpenSSL::SSL::SSLContext#session_cache_mode= OpenSSL::SSL::SSLContext#session_cache_size OpenSSL::SSL::SSLContext#session_cache_size= OpenSSL::SSL::SSLContext#session_cache_stats OpenSSL::SSL::SSLContext#session_get_cb OpenSSL::SSL::SSLContext#session_get_cb= OpenSSL::SSL::SSLContext#session_new_cb OpenSSL::SSL::SSLContext#session_new_cb= OpenSSL::SSL::SSLContext#session_remove_cb OpenSSL::SSL::SSLContext#session_remove_cb= OpenSSL::SSL::SSLContext#timeout OpenSSL::SSL::SSLContext#timeout= OpenSSL::SSL::SSLContext#ssl_timeout OpenSSL::SSL::SSLContext#ssl_timeout= OpenSSL::SSL::SSLContext#flush_sessions
require "openssl"

context = OpenSSL::SSL::SSLContext.new
context.session_id_context = "garden"
context.session_cache_mode = OpenSSL::SSL::SSLContext::SESSION_CACHE_CLIENT
context.session_cache_size = 16
context.timeout = 120
p [context.session_id_context, context.session_cache_mode, context.session_cache_size, context.ssl_timeout]
context.ssl_timeout = 60
p [context.timeout, context.session_cache_stats.values.all?(&:zero?)]
get = proc { |socket, id| nil }
added = proc { |socket, session| true }
removed = proc { |ctx, session| nil }
context.session_get_cb = get
context.session_new_cb = added
context.session_remove_cb = removed
p [context.session_get_cb.equal?(get), context.session_new_cb.equal?(added),
   context.session_remove_cb.equal?(removed)]
context.flush_sessions(Time.utc(2024, 1, 1))
p context.session_cache_stats[:cache_num]
