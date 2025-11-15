require_relative "node"

class HashMap
  INITIAL_CAPACITY = 16

  def initialize
    @load_factor = 0.75
    @capacity = INITIAL_CAPACITY
    @buckets = Array.new(@capacity)
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
        
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
        
    index = hash_code % @capacity

    raise IndexError if index.negative? || index >= @buckets.length

    index
  end

  def set(key, value)
    index = hash(key)

    bucket = @buckets[index]

    new_node = Node.new(key, value)

    if bucket.nil?
      @buckets[index] = new_node
    else
      current_node = bucket

      loop do
        if current_node.key == key
          current_node.value = value
          break
        elsif current_node.next_node.nil?
          current_node.next_node = new_node
          break
        end
        current_node = current_node.next_node
      end
    end

    check_load_factor
  end

  def check_load_factor
    puts load = length / @capacity.to_f
    @capacity *= 2 if load > @load_factor
  end

  #get(key) takes one argument as a key and returns the value that is assigned to this key. If key is not found, return nil.
  def get(key)
    index = hash(key)
    bucket = @buckets[index]
    current_node = bucket
    
    loop do
      return nil if current_node.nil?
      return current_node.value if current_node.key == key
      
      current_node = current_node.next_node
    end
    
  end
  
  #has?(key) takes a key as an argument and returns true or false based on whether or not the key is in the hash map.
  def has?(key)
    get(key) ? true : false
  end

  #remove(key) takes a key as an argument. If the given key is in the hash map, it should remove the entry with that key and return the deleted entry’s value. If the key isn’t in the hash map, it should return nil.
  def remove(key)
    index = hash(key)
    bucket = @buckets[index]

    current_node = bucket
    
    if current_node.nil?
      return nil
    elsif current_node.key == key
      @buckets[index] = current_node.next_node
      return current_node.key
    end
    

    loop do
      previous_node = current_node
      current_node = current_node.next_node

      if current_node.nil?
        return nil
      elsif current_node.key == key
        previous_node.next_node = current_node.next_node
        return current_node.key
      end
    end
    
  end

  #length returns the number of stored keys in the hash map.
  def length
    count = 0

    @buckets.each do |bucket|
      current_node = bucket
      until current_node.nil?
        count += 1
        current_node = current_node.next_node
      end
    end

    count
  end

  #clear removes all entries in the hash map.
  def clear
    @buckets = Array.new
    @capacity = INITIAL_CAPACITY
  end
  
  #keys returns an array containing all the keys inside the hash map.
  def keys
    keys = []

    @buckets.each do |bucket|
      current_node = bucket
      until current_node.nil?
        keys.push current_node.key
        current_node = current_node.next_node
      end
    end

    keys
    
  end

  #values returns an array containing all the values.
  def values
    values = []

    @buckets.each do |bucket|
      current_node = bucket
      until current_node.nil?
        values.push current_node.value
        current_node = current_node.next_node
      end
    end

    values
    
  end
  #entries returns an array that contains each key, value pair. Example: [[first_key, first_value], [second_key, second_value]]
  def entries
    entries = []

    @buckets.each do |bucket|
      current_node = bucket
      until current_node.nil?
        entries.push [current_node.key, current_node.value]
        current_node = current_node.next_node
      end
    end

    entries
    
  end

end