require "./spec_helper"

describe VFS do
  p __DIR__
  p Path[__DIR__]
  p Path.home
  p Path["dir/"].expand(home: __DIR__)
  p Path["#{__DIR__}/dir/"].normalize(remove_final_separator: false)
end
