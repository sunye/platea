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
    argument_line = []
    opt = []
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
    file['requires'].each do |key|
      opt.push("-r").push(key)
      #argument_line.push(" -#{key}")
    end
    file['commandArgs'].each do |key|
      opt.push(key)
    end

    opt.push(file["projectFolder"]+"/*.adoc")

    # parses the content of the config file into a string of arguments
    file['commonsConfig'].each do |key|
      opt.push("-a").push(key)
      #argument_line.push(" -a #{key}")
    end

    puts(opt)
    %% return argument_line %

    options = Asciidoctor::Cli::Options.new backend: 'revealjs'

    # FIXME (from asciidoctor-pdf) provide an API in Asciidoctor for sub-components to print version information
    unless argument_line != ['-v'] && (argument_line & ['-V', '--version']).empty?
      $stdout.write %(Asciidoctor reveal.js #{Asciidoctor::Revealjs::VERSION} using )
      options.print_version
      puts("bu")
      exit 0
    end

    test = ["-r","asciidoctor-diagram","-r","asciidoctor-kroki","lib/parser/*.adoc"]
    # FIXME (from bespoke) This is a really bizarre API. Please make me simpler.
    if Integer === (result = options.parse! opt)
      exit result
    else
      puts("oui")
      invoker = Asciidoctor::Cli::Invoker.new options
      GC.start
      invoker.invoke!
      FileUtils.move(Dir["#{file["projectFolder"]}/**/*.html"], "ressource")
      exit invoker.code
    end
  end
end

#task testing
#test_task = ConfigParserTask.new
#puts test_task.execute(['lib/parser/test.yaml'])
