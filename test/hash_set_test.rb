require "minitest/autorun"
require_relative "../lib/hash_set"

describe HashSet do
  before do
    @set = HashSet.new
  end

  describe "#add" do
    it "adds a key to the set" do
      @set.add("cat")
      _(@set.include?("cat")).must_equal(true)
    end

    it "does not duplicate a key that is already present" do
      @set.add("cat")
      @set.add("cat")
      _(@set.length).must_equal(1)
    end

    it "returns the set itself so calls can be chained" do
      result = @set.add("cat")
      _(result).must_be_same_as(@set)
    end
  end

  describe "#include?" do
    it "returns true for a stored key" do
      @set.add("cat")
      _(@set.include?("cat")).must_equal(true)
    end

    it "returns false for a key that is not in the set" do
      @set.add("cat")
      _(@set.include?("dog")).must_equal(false)
    end

    it "returns false on an empty set" do
      _(@set.include?("cat")).must_equal(false)
    end
  end

  describe "#length" do
    it "returns 0 for an empty set" do
      _(@set.length).must_equal(0)
    end

    it "returns the number of stored keys" do
      @set.add("cat")
      @set.add("dog")
      _(@set.length).must_equal(2)
    end
  end
end