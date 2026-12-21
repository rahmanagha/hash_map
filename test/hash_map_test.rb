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

  describe "#set" do
    it "adds key and value pair to bucket" do
      @hash_map.set("Bruce", "Wayne")
      _(@hash_map.get("Bruce")).must_equal("Wayne")
    end

    it "overwrites existing value if key is the same" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Bruce", "Lee")
      _(@hash_map.get("Bruce")).must_equal("Lee")
    end

    it "two distinct keys don't overwrite each other's value" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      _(@hash_map.get("Rama")).must_equal(1)
      _(@hash_map.get("Sita")).must_equal(2)
    end
  end

  describe "#get" do
    it "returns nil for a missing key" do
      @hash_map.set("Bruce", "Wayne")
      _(@hash_map.get("Brute")).must_be_nil
    end
  end

  describe "#has?" do
    
    it "returns true if key is in the hash map" do
      @hash_map.set("Bruce", "Wayne")
      _(@hash_map.has?("Bruce")).must_equal(true)
    end

    it "returns false if key is not in the populated hash map" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Tony", "Stark")
      _(@hash_map.has?("Brute")).must_equal(false)
    end

    it "returns false if the map is empty" do
      _(@hash_map.has?("Bruce")).must_equal(false)
    end

    it "when the value for the key is nil" do
      @hash_map.set("Bruce", nil)
      _(@hash_map.has?("Bruce")).must_equal(true)
    end

    it "returns false when absent key hashes to an occupied bucket" do
      @hash_map.set("Rama", 1)
      _(@hash_map.has?("Sita")).must_equal(false)
    end
  end

  describe "#remove" do
    it "removes the entry with that key and return the deleted entry’s value" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Tony", "Stark")
      _(@hash_map.remove("Bruce")).must_equal("Wayne")
      _(@hash_map.has?("Bruce")).must_equal(false)
    end

    it "returns nil for a missing key" do
      @hash_map.set("Bruce", "Wayne")
      _(@hash_map.remove("Tony")).must_be_nil
    end

    it "returns nil for an empty map" do
      _(@hash_map.remove("Bruce")).must_be_nil
    end

    it "removes the key whose stored value is nil" do
      @hash_map.set("dog", nil)
      _(@hash_map.remove("dog")).must_be_nil
      _(@hash_map.has?("dog")).must_equal(false)
    end

    it "removes a non-head entry and preserves the rest of the bucket" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      _(@hash_map.remove("Sita")).must_equal(2)
      _(@hash_map.has?("Sita")).must_equal(false)
      _(@hash_map.has?("Rama")).must_equal(true)
    end

    it "removes the head entry of a bucket" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      _(@hash_map.remove("Rama")).must_equal(1)
      _(@hash_map.has?("Sita")).must_equal(true)
      _(@hash_map.has?("Rama")).must_equal(false)
    end

    it "returns nil when absent key hashes to an occupied bucket" do
      @hash_map.set("Rama", 1)
      _(@hash_map.remove("Sita")).must_be_nil
      _(@hash_map.has?("Rama")).must_equal(true)
    end
  end

  describe "#length" do
    it "returns zero for an empty map" do
      _(@hash_map.length).must_equal(0)
    end

    it "returns one for a single entry map" do
      @hash_map.set("cat", 1)
      _(@hash_map.length).must_equal(1)
    end

    it "returns number of entries for a map with multiple entries" do
      @hash_map.set("cat", 1)
      @hash_map.set("dog", 2)
      @hash_map.set("bird", 3)
      _(@hash_map.length).must_equal(3)
    end

    it "doesn't change after one of the entries got overwritten" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Bruce", "Lee")
      _(@hash_map.length).must_equal(1)
    end

    it "counts both entries after collision" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      _(@hash_map.length).must_equal(2)
    end

    it "counts entries with the value of nil" do
      @hash_map.set("dog", nil)
      _(@hash_map.length).must_equal(1)
    end

    it "decreases by one after a remove" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.remove("dog")
      _(@hash_map.length).must_equal(1)
    end

    it "doesn't change after removing a missing key" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.remove("bird")
      _(@hash_map.length).must_equal(2)
    end
  end

  describe "#clear" do
    it "leaves a populated map with length 0 and makes previously present keys unreachable" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.clear
      _(@hash_map.length).must_equal(0)
      _(@hash_map.has?("cat")).must_equal(false)
    end

    it "doesn't raise an error on empty map" do
      @hash_map.clear
      _(@hash_map.length).must_equal(0)
    end

    it "removes entries across multiple buckets including colliding keys" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Tony", "Stark")
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      @hash_map.clear
      _(@hash_map.length).must_equal(0)
      _(@hash_map.has?("Bruce")).must_equal(false)
      _(@hash_map.has?("Tony")).must_equal(false)
      _(@hash_map.has?("Rama")).must_equal(false)
      _(@hash_map.has?("Sita")).must_equal(false)
    end

    it "resets capacity to 16 after clear on a grown map" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      _(@hash_map.capacity).must_equal(32)
      @hash_map.clear
      _(@hash_map.capacity).must_equal(16)
      _(@hash_map.bucket.length).must_equal(16)
      _(@hash_map.length).must_equal(0)
    end
  end

  describe "#keys" do
    it "returns an empty array for an empty map" do
      _(@hash_map.keys).must_equal([])
    end

    it "returns array of one key for a single entry map" do
      @hash_map.set("dog", 1)
      _(@hash_map.keys).must_equal(["dog"])
    end

    it "returns array of all the keys for a multiple entries map" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.set("bird", 3)
      keys = @hash_map.keys
      _(keys.length).must_equal(3)
      _(keys.include?("bird")).must_equal(true)
      _(keys.include?("dog")).must_equal(true)
      _(keys.include?("cat")).must_equal(true)
    end

    it "does not duplicate a key after an overwrite" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Bruce", "Lee")
      _(@hash_map.keys).must_equal(["Bruce"])
    end

    it "includes both keys after a collision" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      keys = @hash_map.keys
      _(keys.length).must_equal(2)
      _(keys.include?("Rama")).must_equal(true)
      _(keys.include?("Sita")).must_equal(true)
    end

    it "includes a key with a nil value" do
      @hash_map.set("Bruce", nil)
      _(@hash_map.keys).must_equal(["Bruce"])
    end

    it "omits a removed key" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.remove("dog")
      _(@hash_map.keys).must_equal(["cat"])
    end

    it "returns an empty array after clear" do
      @hash_map.set("Bruce", "Lee")
      @hash_map.clear
      _(@hash_map.keys).must_equal([])
    end
  end

  describe "#values" do
    it "returns an empty array for an empty map" do
      _(@hash_map.values).must_equal([])
    end

    it "returns array of one value for a single entry map" do
      @hash_map.set("dog", 1)
      _(@hash_map.values).must_equal([1])
    end

    it "returns array of all the values for a multiple entries map" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.set("bird", 3)
      values = @hash_map.values
      _(values.length).must_equal(3)
      _(values.include?(1)).must_equal(true)
      _(values.include?(3)).must_equal(true)
      _(values.include?(2)).must_equal(true)
    end

    it "does not duplicate a value after an overwrite" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Bruce", "Lee")
      _(@hash_map.values).must_equal(["Lee"])
    end

    it "includes both values after a collision" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      values = @hash_map.values
      _(values.length).must_equal(2)
      _(values.include?(1)).must_equal(true)
      _(values.include?(2)).must_equal(true)
    end

    it "includes a nil value" do
      @hash_map.set("Bruce", nil)
      _(@hash_map.values).must_equal([nil])
    end

    it "keeps duplicate values from different keys" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 1)
      values = @hash_map.values
      _(values.length).must_equal(2)
      _(values.include?(1)).must_equal(true)
    end

    it "omits a removed value" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.remove("dog")
      _(@hash_map.values).must_equal([2])
    end

    it "returns an empty array after clear" do
      @hash_map.set("Bruce", "Lee")
      @hash_map.clear
      _(@hash_map.values).must_equal([])
    end
  end

  describe "#entries" do
    
    it "returns an empty array for an empty map" do
      _(@hash_map.entries).must_equal([])
    end

    it "returns array of pairs for a single entry" do
      @hash_map.set("dog", 1)
      _(@hash_map.entries).must_equal([["dog", 1]])
    end

    it "returns arrays of pairs for multiple entries" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.set("bird", 3)
      entries = @hash_map.entries
      _(entries.length).must_equal(3)
      _(entries.include?(["dog", 1])).must_equal(true)
      _(entries.include?(["cat", 2])).must_equal(true)
      _(entries.include?(["bird", 3])).must_equal(true)
    end

    it "does not duplicate an entry after an overwrite" do
      @hash_map.set("Bruce", "Wayne")
      @hash_map.set("Bruce", "Lee")
      _(@hash_map.entries).must_equal([["Bruce", "Lee"]])
    end

    it "includes both entries after a collision" do
      @hash_map.set("Rama", 1)
      @hash_map.set("Sita", 2)
      entries = @hash_map.entries
      _(entries.length).must_equal(2)
      _(entries.include?(["Rama", 1])).must_equal(true)
      _(entries.include?(["Sita", 2])).must_equal(true)
    end

    it "includes an entry with nil value" do
      @hash_map.set("Bruce", nil)
      _(@hash_map.entries).must_equal([["Bruce", nil]])
    end

    it "preserves duplicate values as separate entries" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 1)
      entries = @hash_map.entries
      _(entries.length).must_equal(2)
      _(entries.include?(["dog", 1])).must_equal(true)
      _(entries.include?(["cat", 1])).must_equal(true)
    end

    it "omits a removed entry" do
      @hash_map.set("dog", 1)
      @hash_map.set("cat", 2)
      @hash_map.remove("dog")
      _(@hash_map.entries).must_equal([["cat", 2]])
    end

    it "returns an empty array after clear" do
      @hash_map.set("Bruce", "Lee")
      @hash_map.clear
      _(@hash_map.entries).must_equal([])
    end
  end

  describe "resizing" do
    it "doubles capacity when entries exceed the load factor" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      _(@hash_map.capacity).must_equal(32)
      _(@hash_map.bucket.length).must_equal(32)
      _(@hash_map.length).must_equal(13)
    end

    it "does not grow at exactly the load factor threshold" do
      (1..12).each { |i| @hash_map.set("key#{i}", i) }
      _(@hash_map.capacity).must_equal(16)
      _(@hash_map.bucket.length).must_equal(16)
      _(@hash_map.length).must_equal(12)
    end

    it "preserves all entries after growing" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      (1..13).each do |i|
      _(@hash_map.get("key#{i}")).must_equal(i)
      end
    end

    it "grows again when entries exceed the new load factor" do
      (1..25).each { |i| @hash_map.set("key#{i}", i) }
      _(@hash_map.capacity).must_equal(64)
      _(@hash_map.length).must_equal(25)
    end

    it "shrinks when entries fall below half the load factor, but not before" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      @hash_map.remove("key13")
      _(@hash_map.capacity).must_equal(32)   # length 12 — not yet underloaded
      _(@hash_map.length).must_equal(12)
      @hash_map.remove("key12")
      _(@hash_map.capacity).must_equal(16)   # length 11 — underloaded
      _(@hash_map.length).must_equal(11)
    end

    it "preserves remaining entries after shrinking" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      @hash_map.remove("key13")
      @hash_map.remove("key12")
      _(@hash_map.capacity).must_equal(16)
      (1..11).each do |i|
        _(@hash_map.get("key#{i}")).must_equal(i)
      end
    end

    it "never shrinks below 16" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      (1..13).each { |i| @hash_map.remove("key#{i}") }
      _(@hash_map.capacity).must_equal(16)
      _(@hash_map.bucket.length).must_equal(16)
    end

    it "resets capacity to 16 after clear on a grown map" do
      (1..13).each { |i| @hash_map.set("key#{i}", i) }
      _(@hash_map.capacity).must_equal(32)
      @hash_map.clear
      _(@hash_map.capacity).must_equal(16)
      _(@hash_map.bucket.length).must_equal(16)
      _(@hash_map.length).must_equal(0)
    end
  end
end