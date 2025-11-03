if __FILE__==$0
    ConfigVariables = {}
    PathToCommons = "config_loc/commons.adoc"
    File.readlines(PathToCommons, chomp: true).each do |line|
        # regex for text between 2 colons : /(?<=:).+?(?=:)/ 
        variableName = line[/(?<=:).+?(?=:)/,0]
        # regex for text after colon plus space : /(?<=: ).+?$/ 
        variableValue = line[/(?<=: ).+?$/,0]
        ConfigVariables[variableName] = variableValue
    end
    puts(ConfigVariables)
end