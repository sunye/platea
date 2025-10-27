##
# Interface to represent a task
#
# Used to implement various tasks needed for the application. Each task should
# implement the `execute` method which takes an optional list of arguments (strings)
##
module Task
  ##
  # Executes the task with the given arguments
  ##
  def execute(args = [])
  end
end