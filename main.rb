require_relative 'lib/cssFetcher/reveal_js_fetcher.rb'
require_relative 'lib/parser/config_parser_task.rb'
require 'fileutils'

#ARGV[0] : file yaml you want to execute
#ARGV[1] : just put projectFolder from yaml file here
#ARGV[2] : folder with your css and javascript conf (optional)
test1 = ARGV[0]
test2 = ARGV[1]
test3 = ARGV[2]

reveal = RevealJsFetcher.new
reveal.execute(["ressource"])

#if a speciific conf is specified, copy it to the ressource folder
if (test3 != nil)
  FileUtils.copy_entry(test3, "ressource")
end
test_task = ConfigParserTask.new
puts test_task.execute([test1, test2])

