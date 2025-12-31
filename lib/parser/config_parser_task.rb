# frozen_string_literal: true
require_relative '../tasks/task'
require "yaml"
require 'asciidoctor-revealjs'
require 'asciidoctor/cli'

class ConfigParserTask
  include Task

  def execute(args = [])
    # checks if the path was provided in the arguments
    if args.length == 0
      puts "please provide the config filepath  as an argument"
      return -1
    end
    #argument_line = ""
    argument_line = Array.new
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
      #argument_line += " -a #{key}"
      argument_line.push("-a")
      argument_line.push(key)
    end
    file['commandArgs'].each do |key|
      #argument_line += " -#{key}"
      argument_line.push("-#{key}")
    end
    %% return argument_line %

    options = Asciidoctor::Cli::Options.new backend: 'revealjs'

    # FIXME (from asciidoctor-pdf) provide an API in Asciidoctor for sub-components to print version information
    unless argument_line != ['-v'] && (argument_line && ['-V', '--version']).empty?
      $stdout.write %(Asciidoctor reveal.js #{Asciidoctor::Revealjs::VERSION} using )
      options.print_version
      exit 0
    end

    # FIXME (from bespoke) This is a really bizarre API. Please make me simpler.
    if Integer === (result = options.parse! argument_line)
      exit result
    else
      invoker = Asciidoctor::Cli::Invoker.new options
      GC.start
      invoker.invoke!
      exit invoker.code
    end
  end
end

#task testing
test_task = ConfigParserTask.new
puts test_task.execute(['config.yaml'])
