require_relative "./node"

class LinkedList 
  attr_accessor :first_node

  include Enumerable

  def initialize(first_node = nil)
    @first_node = first_node
  end
  def append(value)
    node = last_node
    if node
      node.next_node = Node.new(value)
    else
      @first_node = Node.new(value)
    end
  end
  def prepend(value)
    new_node = Node.new(value)
    new_node.next_node = @first_node
    @first_node = new_node
  end
  def size
    return 0 unless @first_node
    count = 1
    current_node = @first_node
    while current_node.next_node
      count += 1
      current_node = current_node.next_node
    end
    count
  end
  def head
    @first_node&.value
  end
  def tail
    last_node&.value
  end
  def at(index)
    node_at(index)&.value
  end
  def pop
    return unless @first_node
    value = @first_node.value
    @first_node = @first_node.next_node
    value
  end
  def contains?(value)
    current_node = @first_node
    while current_node
      return true if current_node.value == value
      current_node = current_node.next_node
    end
    false
  end
  def index(value)
    count = 0
    current_node = @first_node
    while current_node
      return count if current_node.value == value
      count += 1
      current_node = current_node.next_node
    end
  end
  def to_s
    return "" unless @first_node
    result = ""
    current_node = @first_node
    while current_node
      result << "( #{current_node.value} ) -> "
      current_node = current_node.next_node
    end
    result += "nil"
    result
  end
  def insert_at(index, *values)
    raise IndexError, "index out of bounds" unless index >= 0
    current_node = @first_node
    if index == 0 
      return if values.empty?
      former_first = @first_node 
      values.each_with_index do |v, i|
        if i == 0 
          @first_node = Node.new(v)
          current_node = @first_node
        else
          new_node = Node.new(v)
          current_node.next_node = new_node
          current_node = new_node
        end
      end
      current_node.next_node = former_first
      return
    end
    raise IndexError, "index out of bounds" unless @first_node
    current_node = node_at(index-1)
    raise IndexError, "index out of bounds" unless current_node 
    return if values.empty?
    former_next = current_node.next_node
    values.each do |v|
      new_node = Node.new(v)
      current_node.next_node = new_node
      current_node = new_node
    end
    current_node.next_node = former_next
    return
  end
  def remove_at(index)
    raise IndexError, "index out of bounds" unless index >= 0
    raise IndexError, "index out of bounds" unless @first_node
    current_node = @first_node
    if index == 0
      @first_node = current_node.next_node
      return
    end
    current_node = node_at(index-1)
    raise IndexError, "index out of bounds" unless current_node && current_node.next_node
    current_node.next_node = current_node.next_node.next_node
    return
  end
  def each
    current_node = @first_node
    while current_node
      yield current_node.value
      current_node = current_node.next_node
    end
    self
  end
  private
  def last_node
    return unless @first_node
    current_node = @first_node
    while current_node.next_node
      current_node = current_node.next_node
    end
    current_node 
  end
  def node_at(index)
    return if index < 0 #Check if index is negative
    return unless @first_node #Check if list is empty
    current_node = @first_node
    index.times do
      current_node = current_node.next_node
      return unless current_node 
    end
    current_node
  end
end