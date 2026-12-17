# 191: Variables that belong to one thread
#
# `Thread.current[:name]` stores a value that only the current thread sees.
# Web frameworks use this for "the current request" or "the current user".
# (Strictly, these are fiber-local: lesson 193 introduces fibers.)
#
# Run: ./run 191

def log(message) = puts "[#{Thread.current[:request_id]}] #{message}"

threads = %w[req-1 req-2 req-3].map do |id|
  Thread.new do
    Thread.current[:request_id] = id
    sleep rand / 20
    log "handling"
    sleep rand / 20
    log "done"
  end
end
threads.each(&:join)

p Thread.current[:request_id] # nil: the main thread never set one

# Threads can also have names, which show up in error reports.
t = Thread.new { sleep 0.1 }
t.name = "worker"
p t # #<Thread:0x...@worker ...>
t.join

# TRY IT: set Thread.current[:request_id] in the main thread and call log.
