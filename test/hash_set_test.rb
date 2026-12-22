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

  describe "#delete" do
    it "removes the key and returns it" do
      @set.add("cat")
      _(@set.delete("cat")).must_equal("cat")
      _(@set.include?("cat")).must_equal(false)
    end

    it "returns nil for a key that is not in the set" do
      @set.add("cat")
      _(@set.delete("dog")).must_be_nil
    end
  end

  describe "#clear" do
    it "removes all keys" do
      @set.add("cat")
      @set.add("dog")
      @set.clear
      _(@set.length).must_equal(0)
      _(@set.include?("cat")).must_equal(false)
    end
  end

  describe "#to_a" do
    it "returns an empty array for an empty set" do
      _(@set.to_a).must_equal([])
    end

    it "returns all stored keys" do
      @set.add("cat")
      @set.add("dog")
      @set.add("bird")
      arr = @set.to_a
      _(arr.length).must_equal(3)
      _(arr.include?("cat")).must_equal(true)
      _(arr.include?("dog")).must_equal(true)
      _(arr.include?("bird")).must_equal(true)
    end
  end

  describe "#<<" do
    it "adds the key to the set" do
      @set << "cat"
      _(@set.include?("cat")).must_equal(true)
    end

    it "returns the set itself so calls can be chained" do
      @set << "cat" << "dog"
      _(@set.include?("cat")).must_equal(true)
      _(@set.include?("dog")).must_equal(true)
      _(@set.length).must_equal(2)
    end
  end
end