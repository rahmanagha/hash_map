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
end