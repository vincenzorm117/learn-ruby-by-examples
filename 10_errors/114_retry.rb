# 114: Trying again with retry
#
# Inside a rescue, `retry` runs the begin block again from the start. It suits
# failures that may pass, such as a busy network. Always count the attempts,
# or a failure that never passes will loop forever.
#
# Run: ./run 114

class FlakyServer
  def initialize(failures)
    @failures = failures
  end

  def fetch
    if @failures > 0
      @failures -= 1
      raise IOError, "timed out"
    end
    "the data"
  end
end

def fetch_with_retries(server, attempts: 3)
  tries = 0
  begin
    tries += 1
    server.fetch
  rescue IOError => e
    puts "attempt #{tries} failed: #{e.message}"
    retry if tries < attempts
    "gave up"
  end
end

p fetch_with_retries(FlakyServer.new(2))
p fetch_with_retries(FlakyServer.new(5))

# TRY IT: wait a little longer each time, with sleep(0.1 * tries).
