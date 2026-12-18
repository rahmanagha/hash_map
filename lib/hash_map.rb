require_relative "./linked_list"

class HashMap
  attr_reader :load_factor,:capacity,:bucket

  def initialize(capacity = 16)
    @load_factor = 0.75
    @capacity = capacity
    @bucket = Array.new(@capacity)
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
    hash_code
  end
  
  def set(key, value)
    index = hash(key) % capacity
    @bucket[index] ||= LinkedList.new
    entry = @bucket[index].find { |e| e[0] == key }
    if entry
      entry[1] = value
    else
      @bucket[index].append([key, value])
    end
    return
  end

  def get(key)
    index = hash(key) % capacity
    return unless @bucket[index]
    entry = @bucket[index].find { |e| e[0] == key }
    entry&.last
  end

  def has?(key)
    index = hash(key) % capacity
    return false unless @bucket[index]
    entry = @bucket[index].find { |e| e[0] == key }
    !!entry
  end

  def remove(key)
    index = hash(key) % capacity
    return unless @bucket[index]
    entry = @bucket[index].find { |e| e[0] == key }
    return unless entry
    value = entry.last
    entry_index = @bucket[index].index(entry)
    @bucket[index].remove_at(entry_index)
    value
  end
end