module VFS
  abstract class Path < ::Path
    abstract def self.home : Path
  end
end
