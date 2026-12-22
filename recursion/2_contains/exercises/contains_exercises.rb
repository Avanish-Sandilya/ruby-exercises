def contains?(hash, search_value)
  # Write a method that recursively searches for a value in a nested hash.
  # It should return `true` if the object contains that value.
  #
  # Examples:
  # contains?({ foo: { bar: "baz" } }, "baz") # true
  # contains?({ foo: { bar: "baz" } }, "egg") # false
  
  hash.each do |key,value|
    if value==search_value
      return true
    end
    return true if value.is_a?(Hash) && contains?(value,search_value)
  end
  false
end
