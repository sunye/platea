##
# Implementation of TaskManager interface
#
# Uses a TaskQueue to manage tasks and their arguments.
##
class TaskManagerImpl
  include TaskManager

  ##
  # Constructor for TaskManagerImpl, initializes an empty TaskQueue.
  #
  ##
  def initialize
    @task_queue = TaskQueue.new
  end

  ##
  # Queues a task with the given arguments. Arguments can be left empty if not needed.
  ##
  def queueTask(task, args = [])
    @task_queue.enqueue(task, args)
  end

  ##
  # Verify the size of the task queue.
  ##
  def queueSize()
    return @task_queue.size
  end

  ##
  # Runs all queued tasks sequentially in the order they were added.
  ##
  def run()
    until @task_queue.empty?
      task, args = @task_queue.dequeue
      task.execute(args)
    end
  end
end