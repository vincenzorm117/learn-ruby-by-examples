# 189: SizedQueue: slowing down a fast producer
#
# A Thread::SizedQueue holds at most a fixed number of items. When it is
# full, push waits until a consumer takes one. That keeps a fast producer
# from piling up unbounded work for a slow consumer.
#
# Run: ./run 189

queue = Thread::SizedQueue.new(2)

producer = Thread.new do
  5.times do |i|
    queue << i
    puts "produced #{i} (queue now holds #{queue.size})"
  end
  queue.close
end

consumer = Thread.new do
  while (item = queue.pop)
    sleep 0.05 # a slow consumer
    puts "  consumed #{item}"
  end
end

[producer, consumer].each(&:join)

# TRY IT: change the size to 10. When does the producer finish now?
