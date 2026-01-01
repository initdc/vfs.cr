module VFS
  abstract class IO::FileDescriptor < ::IO::FileDescriptor
    abstract def initialize(*, handle : Handle, @close_on_finalize = true, blocking = nil)
    abstract def self.from_stdio(fd : Handle) : self
    abstract def self.get_blocking(fd : Handle) : Bool
    abstract def self.set_blocking(fd : Handle, value : Bool)
    abstract def close_on_exec? : Bool
    abstract def close_on_exec=(value : Bool) : Bool
    abstract def self.fcntl(fd, cmd, arg = 0)
    abstract def fcntl(cmd : Int, arg : Int = 0) : Int
    abstract def info : File::Info
    abstract def seek(offset, whence : Seek = Seek::Set)
    abstract def pos=(value)
    abstract def fsync(flush_metadata : Bool = true) : Nil
    abstract def flock_shared(blocking = true, &)
    abstract def flock_shared(blocking : Bool = true) : Nil
    abstract def flock_exclusive(blocking : Bool = true) : Nil
    abstract def flock_unlock : Nil
    abstract def finalize : Nil
    abstract def tty? : Bool
    abstract def reopen(other : IO::FileDescriptor) : IO::FileDescriptor
  end
end
