##
# Task Manager Interface
#
# Used to manage and execute tasks within the application.
# Lets the user queue tasks in a fifo manner and execute them sequentially.
#
##
module TaskManager

  ##
  # Queues a task with the given arguments. Can be left empty if no arguments are needed.
  ##
  def queueTask(task, args = [])
  end

  ##
  # Verify the size of the task queue.
  ##
  def queueSize()
  end

  ##
  # Runs all queued tasks sequentially in the order they were added.
  ##
  def run()
  end

end