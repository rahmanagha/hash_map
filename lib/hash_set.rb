require_relative "./hash_map"

class HashSet
  def initialize
    @map = HashMap.new
  end

  def add(key)
    @map.set(key, true)
    self
  end

  alias << add

  def include?(key)
    @map.has?(key)
  end

  def length
    @map.length
  end

  def delete(key)
    @map.remove(key) && key
  end

  def clear
    @map.clear
  end

  def to_a
    @map.keys
  end
end