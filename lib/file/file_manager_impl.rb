require_relative  'file_manager'
require_relative  'permissions'

class FileManagerImpl
  include FileManager

  def initialize(file = [])
    @file = file
    @permission = "read_write"
  end

  def open(path, permissions)
    @file = File.open(path, permissions)

    return File.read(path).split
  end
  
  def read(line)
    return @file.readlines[line-1]
  end

  def readAll()
    return @file.readlines
  end

  def write_new(line, content)
    print @permission
    if @permission == "read_write"
      lines = @file.readlines

      lines.insert(line, content)
      
      File.write(@file.path, lines.join, mode: "w")

      @file = File.open(@file.path, "r")
    else
      puts "You can only read this file"
    end
  end

  def write_replace(line, content)
    if @permission == "read_write"
      lines = @file.readlines

      lines[line-1] = content

      File.write(@file.path, lines.join, mode: "w")

      @file = File.open(@file.path, "r")
    else
      puts "You can only read this file"
    end
  end

  def close()
    @file = File.write(@file.path, lines.join, mode: "w")
  end
end
