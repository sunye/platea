require_relative 'lib/tasks'
require_relative 'lib/parser/config_parser_task.rb'

taskManager = TaskManagerImpl.new
parsingTask = ConfigParserTask.new
taskManager.queueTask(parsingTask, ["config.yaml"])
taskManager.run()