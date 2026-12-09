require "redis"

require "./marten_redis_session/settings"
require "./marten_redis_session/store"

module MartenRedisSession
  VERSION = "0.3.1"
end

# Registers the Redis session store.
Marten::HTTP::Session::Store.register("redis", MartenRedisSession::Store)
