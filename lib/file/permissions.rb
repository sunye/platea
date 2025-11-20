class Permissions
  enum = Enumerator.new do |y|
    y << 'read_only'
    y << 'read_write'
  end
end