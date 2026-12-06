require "minitest/autorun"
require_relative "../lib/hash_map"

describe HashMap do
  before do
    @hash_map = HashMap.new
  end

  describe "#hash" do
    it "returns same hash code for same key with different instances" do
      @hash_map_2 = HashMap.new
      key1 = @hash_map.hash("Jane")
      key2 = @hash_map_2.hash("Jane")
      _(key1).must_equal(key2)
    end

    it "returns an integer" do
      _(@hash_map.hash("Jon")).must_be_kind_of(Integer)
    end

    it "returns different hashes for different keys" do
      _(@hash_map.hash("John")).wont_equal(@hash_map.hash("Jane"))
    end
  end
end