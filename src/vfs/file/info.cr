module VFS
  abstract class File < IO::FileDescriptor
    abstract struct Info
      abstract def size : Int64
      abstract def permissions : Permissions
      abstract def type : Type
      abstract def flags : Flags
      abstract def modification_time : Time
      abstract def owner_id : String
      abstract def group_id : String
      abstract def same_file?(other : self) : Bool
      abstract def self.readable?(path : Path | String) : Bool
      abstract def self.writable?(path : Path | String) : Bool
      abstract def self.executable?(path : Path | String) : Bool
    end
  end
end
