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
end