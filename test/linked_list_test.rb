require "minitest/autorun"
require_relative "../lib/linked_list"

describe LinkedList do
  before do
    @list = LinkedList.new
  end

  describe "#append" do
    it "adds a node to the empty list" do
      @list.append("dog")
      _(@list.to_s).must_equal("( dog ) -> nil")
    end

    it "adds to the end of a non-empty list" do
      @list.append("dog")
      @list.append("cat")
      _(@list.to_s).must_equal("( dog ) -> ( cat ) -> nil")
    end
  end

  describe "#size" do
    it "returns 0 for an empty list" do
      _(@list.size).must_equal(0)
    end

    it "returns number of nodes" do
      @list.append("dog")
      @list.append("cat")
      _(@list.size).must_equal(2)
    end
  end

  describe "#prepend" do
    it "adds a node to the empty list" do
      @list.prepend("cat")
      _(@list.to_s).must_equal("( cat ) -> nil")
    end

    it "adds to the start of a non-empty list" do
      @list.prepend("dog")
      @list.prepend("cat")
      _(@list.to_s).must_equal("( cat ) -> ( dog ) -> nil")
    end 
  end

  describe "#head" do
    it "returns nil for an empty list" do
      _(@list.head).must_be_nil
    end

    it "returns the value of first node" do
      @list.append("dog")
      @list.append("cat")
      _(@list.head).must_equal("dog")
    end

    it "returns nil when the first node's stored value is nil, but the list is not empty" do
      @list.append(nil)
      _(@list.head).must_be_nil
      _(@list.size).must_equal(1)
      _(@list.to_s).must_equal("(  ) -> nil")
    end
  end

  describe "#tail" do
    it "returns nil for an empty list" do
      _(@list.tail).must_be_nil
    end

    it "returns the value of last node" do
      @list.append("dog")
      @list.append("cat")
      _(@list.tail).must_equal("cat")
    end

    it "returns nil when the last node's stored value is nil, but the list is not empty" do
      @list.append("dog")
      @list.append(nil)
      _(@list.tail).must_be_nil
      _(@list.size).must_equal(2)
      _(@list.to_s).must_equal("( dog ) -> (  ) -> nil")
    end
  end

  describe "#pop" do
    it "returns nil for an empty list" do
      _(@list.pop).must_be_nil
    end
    it "makes list with one node empty and returns value of the removed node" do
      @list.append("dog")
      _(@list.pop).must_equal("dog")
      _(@list.to_s).must_equal("")
    end

    it "removes first node from list and returns its value" do
      @list.append("cat")
      @list.append("dog")
      @list.append("bird")
      _(@list.pop).must_equal("cat")
      _(@list.size).must_equal(2)
      _(@list.to_s).must_equal("( dog ) -> ( bird ) -> nil")
    end
  end

  describe "#at" do
    it "returns nil for an empty list" do
      _(@list.at(0)).must_be_nil
    end

    it "returns value of node with valid index" do
      @list.append("cat")
      @list.append("dog")
      _(@list.at(0)).must_equal("cat")
    end

    it "returns nil with out-of-range indices" do
      @list.append("cat")
      _(@list.at(1)).must_be_nil
      _(@list.at(10)).must_be_nil
    end

    it "returns nil for a negative index" do
      @list.append("cat")
      _(@list.at(-1)).must_be_nil
    end
  end

  describe "#contains?" do

    it "returns true if value is in the list" do
      @list.append("cat")
      _(@list.contains?("cat")).must_equal(true)
    end

    it "returns false if value isn't in the list" do
      @list.append("cat")
      _(@list.contains?("dog")).must_equal(false)
    end

    it "returns true even if there are more than one match" do
      @list.append("dog")
      @list.append("cat")
      @list.append("dog")
      @list.append("cat")
      _(@list.contains?("cat")).must_equal(true)
    end

    it "returns false for an empty list" do
      _(@list.contains?("cat")).must_equal(false)
    end
  end

  describe "#index" do
    
    it "returns index of an node that contains value" do
      @list.append("dog")
      @list.append("cat")
      _(@list.index("cat")).must_equal(1)
    end

    it "returns index of first matched value even if there is duplicate" do
      @list.append("cat")
      @list.append("dog")
      @list.append("cat")
      _(@list.index("cat")).must_equal(0)
    end

    it "returns nil for non-existent value" do
      @list.append("cat")
      @list.append("dog")
      _(@list.index("bird")).must_be_nil
    end
  end
  describe "#to_s" do
    it "returns empty string for empty list" do
      _(@list.to_s).must_equal("")
    end

    it "returns string representation of single node of the list" do
      @list.append("cat")
      _(@list.to_s).must_equal("( cat ) -> nil")
    end

    it "returns string representation of multiple nodes of the list" do
      @list.append("dog")
      @list.append("cat")
      @list.append("bird")
      _(@list.to_s).must_equal("( dog ) -> ( cat ) -> ( bird ) -> nil")
    end

    it "returns string representation of the node's stored value even if it is nil" do
      @list.append("dog")
      @list.append(nil)
      _(@list.to_s).must_equal("( dog ) -> (  ) -> nil")
    end
  end

  describe "#insert_at" do
    it "inserts new nodes with the given values at given index and preserves the order" do
      @list.append("dog")
      @list.append("cat")
      @list.insert_at(1,"bird","fish")
      _(@list.size).must_equal(4)
      _(@list.to_s).must_equal("( dog ) -> ( bird ) -> ( fish ) -> ( cat ) -> nil")
    end

    it "inserts to head of the list when index is zero and list is not empty" do
      @list.append("dog")
      @list.insert_at(0, "cat")
      _(@list.to_s).must_equal("( cat ) -> ( dog ) -> nil")
    end

    it "inserts to head of the list when index is zero and list is empty" do
      @list.insert_at(0, "cat")
      _(@list.to_s).must_equal("( cat ) -> nil")
      _(@list.size).must_equal(1)
    end

    it "raises an IndexError if it is called with an index that is out of bounds" do
      @list.append("dog")
      @list.append("cat")
      error = assert_raises(IndexError) { @list.insert_at(3, "bird") }
      _(error.message).must_equal("index out of bounds")
    end

    it "raises an IndexError if index is negative" do
      @list.append("cat")
      _{ @list.insert_at(-1, "bird") }.must_raise(IndexError)
    end

    it "appends when index equals size" do
      @list.append("dog")
      @list.append("cat")
      @list.insert_at(2, "bird")
      _(@list.to_s).must_equal("( dog ) -> ( cat ) -> ( bird ) -> nil")
    end

    it "is a no-op when called with no values at index 0" do
      @list.append("dog")
      @list.insert_at(0)
      _(@list.to_s).must_equal("( dog ) -> nil")
      _(@list.size).must_equal(1)
    end

    it "raises even with no values when index is out of bounds" do
      @list.append("dog")
      @list.append("cat")
      assert_raises(IndexError) { @list.insert_at(3) }
    end

    it "raises on an empty list when index is not zero" do
      assert_raises(IndexError) { @list.insert_at(1, "cat") }
    end

    it "preserves order when inserting multiple values at index 0" do
      @list.append("dog")
      @list.insert_at(0, "cat", "bird")
      _(@list.to_s).must_equal("( cat ) -> ( bird ) -> ( dog ) -> nil")
    end
  end
  
  describe "#remove_at" do
    
    it "removes the head of list when index is zero" do
      @list.append("dog")
      @list.append("cat")
      @list.append("bird")
      @list.remove_at(0)
      _(@list.size).must_equal(2)
      _(@list.to_s).must_equal("( cat ) -> ( bird ) -> nil")
    end
  
    it "removes head of the list when list have one node and index is zero" do
      @list.append("cat")
      @list.remove_at(0)
      _(@list.size).must_equal(0)
      _(@list.to_s).must_equal("")
    end

    it "removes the last node" do
      @list.append("dog")
      @list.append("cat")
      @list.remove_at(1)
      _(@list.size).must_equal(1)
      _(@list.to_s).must_equal("( dog ) -> nil")
    end

    it "removes a node from the middle and relinks its neighbors" do
      @list.append("dog")
      @list.append("cat")
      @list.append("bird")
      @list.remove_at(1)
     _(@list.to_s).must_equal("( dog ) -> ( bird ) -> nil")
    end

    it "raises an IndexError when list is empty" do
      error = assert_raises(IndexError) { @list.remove_at(0) }
      _(error.message).must_equal("index out of bounds")
    end

    it "raises an IndexError when index equals size" do
      @list.append("dog")
      @list.append("cat")
      assert_raises(IndexError) { @list.remove_at(2) }
    end

    it "raises an IndexError when index is greater than size" do
      @list.append("dog")
      @list.append("cat")
      assert_raises(IndexError) { @list.remove_at(3) }
    end

    it "raises an IndexError when index is negative" do
      @list.append("dog")
      assert_raises(IndexError) { @list.remove_at(-1) }
    end
  end

  describe "#each" do
    it "does not call the block for an empty list" do
      called = false
      @list.each { |_| called = true }
      _(called).must_equal(false)
    end

    it "yields the value of the single node" do
      @list.append("dog")
      yielded = []
      @list.each { |value| yielded << value }
      _(yielded).must_equal(["dog"])
    end

    it "yields each value in list order" do
      @list.append("dog")
      @list.append("cat")
      @list.append("bird")
      yielded = []
      @list.each { |value| yielded << value }
      _(yielded).must_equal(["dog", "cat", "bird"])
    end

    it "yields nil for a node whose stored value is nil" do
      @list.append("dog")
      @list.append(nil)
      @list.append("cat")
      yielded = []
      @list.each { |value| yielded << value }
      _(yielded).must_equal(["dog", nil, "cat"])
    end

    it "returns the receiver" do
      @list.append("dog")
      result = @list.each { |v| }
      _(result).must_be_same_as(@list)
    end

    it "raises LocalJumpError when called without a block" do
      @list.append("dog")
      _{ @list.each }.must_raise(LocalJumpError)
    end
  end
end