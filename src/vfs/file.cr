require "./file/info"
require "./file/tempfile"

module VFS
  abstract class File < IO::FileDescriptor
    abstract def initialize(filename : Path | String, mode = "r", perm = DEFAULT_CREATE_PERMISSIONS, encoding = nil, invalid = nil)
    abstract def self.info?(path : Path | String, follow_symlinks = true) : Info?
    abstract def self.info(path : Path | String, follow_symlinks = true) : Info
    abstract def self.exists?(path : Path | String) : Bool
    abstract def self.chown(path : Path | String, uid : Int = -1, gid : Int = -1, follow_symlinks = false) : Nil
    abstract def self.chmod(path : Path | String, permissions : Int | Permissions) : Nil
    abstract def self.delete(path : Path | String) : Nil
    abstract def self.delete?(path : Path | String) : Bool
    abstract def self.realpath(path : Path | String) : String
    abstract def self.link(old_path : Path | String, new_path : Path | String) : Nil
    abstract def self.symlink(old_path : Path | String, new_path : Path | String) : Nil
    abstract def self.readlink(path : Path | String) : String
    abstract def self.readlink?(path : Path | String) : String?
    abstract def self.rename(old_filename : Path | String, new_filename : Path | String) : Nil
    abstract def self.utime(atime : Time, mtime : Time, filename : Path | String) : Nil
  end
end
