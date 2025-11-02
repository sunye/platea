if __FILE__==$0
    ConfigVariables = {}
    PathToCommons = "config_loc/commons.adoc"
    File.readlines(PathToCommons, chomp: true).each do |line|
        # regex for text between 2 colons : /(?<=:).+?(?=:)/ 
        variableName = line[/(?<=:).+?(?=:)/,0]
        # regex for text after colon plus space : /(?<=: ).+?$/ 
        varaiableValue = line[/(?<=: ).+?$/,0]
        ConfigVariables[variableName] = varaiableValue
    end
    puts(ConfigVariables)
end