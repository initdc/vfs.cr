module VFS
  abstract class Dir < ::Dir
    abstract def initialize(path : Path | String)
    abstract def read : String?
    abstract def rewind : self
    abstract def info : File::Info
    abstract def close : Nil
    abstract def self.current : String
    abstract def self.cd(path : Path | String) : String
    abstract def self.cd(path : Path | String, &)
    abstract def self.tempdir : String
    abstract def self.mkdir(path : Path | String, mode : Int32 = 0o777) : Nil
    abstract def self.delete(path : Path | String) : Nil
    abstract def self.delete?(path : Path | String) : Bool
  end
end
