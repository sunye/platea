# frozen_string_literal: true
require_relative '../tasks/task'
require "yaml"

class ConfigParserTask
  include Task

  def execute(args = [])
    # checks if the path was provided in the arguments
    if args.length == 0
      puts "please provide the config filepath  as an argument"
      return -1
    end
    argument_line = ""
    # makes sure that the path provided is correct
    begin
      file = YAML.load_file(args.first)
    rescue Errno::ENOENT
      puts "File not found: #{args.first}"
      return -1
    rescue ArgumentError
      puts "Argument Error: #{args.first}"
      return -1
    end
    # parses the content of the config file into a string of arguments
    file['commonsConfig'].each do |key|
      argument_line += " -a #{key}"
    end
    file['commandArgs'].each do |key|
      argument_line += " -#{key}"
    end
    return argument_line
  end
end

#task testing
test_task = ConfigParserTask.new
puts test_task.execute(['config.yaml'])
