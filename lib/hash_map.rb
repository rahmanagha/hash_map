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
    index = index_for(key)
    @bucket[index] ||= LinkedList.new
    entry = entry_for(@bucket[index], key)
    if entry
      entry[1] = value
    else
      @bucket[index].append([key, value])
      resize(:grow) if overloaded?
    end
    return
  end

  def get(key)
    index = index_for(key)
    return unless @bucket[index]
    entry = entry_for(@bucket[index], key)
    entry&.last
  end

  def has?(key)
    index = index_for(key)
    return false unless @bucket[index]
    entry = entry_for(@bucket[index], key)
    !!entry
  end

  def remove(key)
    index = index_for(key)
    return unless @bucket[index]
    entry = entry_for(@bucket[index], key)
    return unless entry
    value = entry.last
    entry_index = @bucket[index].index(entry)
    @bucket[index].remove_at(entry_index)
    resize(:shrink) if underloaded?
    value
  end

  def length
    @bucket.compact.sum {|b| b.size}
  end

  def clear
    @capacity = 16
    @bucket = Array.new(@capacity)
  end

  def keys
    @bucket.compact.each_with_object([]) do |b, k|
      b.each do |e|
        k << e[0]
      end
    end
  end

  def values
    @bucket.compact.each_with_object([]) do |b, v|
      b.each do |e|
        v << e[1]
      end
    end
  end

  def entries
    @bucket.compact.each_with_object([]) do |b, ents|
      b.each do |e|
        ents << e.dup
      end
    end
  end

  private

  def index_for(key)
    index = hash(key) % capacity
    raise IndexError if index.negative? || index >= @bucket.length
    index
  end

  def entry_for(bucket, key)
    bucket.find { |e| e[0] == key }
  end

  def overloaded?
    @capacity * @load_factor < length
  end

  def underloaded?
    (@capacity * @load_factor) / 2 > length
  end

  def resize(direction)
    new_capacity = case direction
                   when :grow then @capacity * 2
                   when :shrink then @capacity / 2
                   else return
                   end

    return if direction == :shrink && @capacity <= 16

    existing_entries = entries
    @capacity = new_capacity
    @bucket = Array.new(@capacity)

    existing_entries.each do |key, value|
      set(key, value)
    end
  end
end