module VFS
  abstract class File < IO::FileDescriptor
    abstract def self.tempfile(prefix : String?, suffix : String?, *, dir : String = Dir.tempdir, encoding = nil, invalid = nil)
  end
end
