##
# This class implements a simple task queue. It allows for task to be enqueued alongside their
# arguments, and to dequeue the first task-arg pair in the queue.
##
class TaskQueue
  ##
  # Creates a new TaskQueue object
  #
  # A task queue is simply an array whose methods are restricted to push and shift to
  # simulate enqueueing and dequeueing.
  #
  ## 
  def initialize
    @queue = Array.new
  end

  ##
  # Enqueues a task and its arguments to the queue.
  ##
  def enqueue(task, args = [])
    @queue.push([task, args])
  end

  ##
  # Dequeues and returns the first task-arguments pair from the queue.
  ##
  def dequeue
    return @queue.shift
  end

  ##
  # Checks if the queue is empty.
  ##
  def empty?
    return @queue.empty?
  end

  ##
  # Returns the number of items in the queue.
  def size
    return @queue.size
  end
end