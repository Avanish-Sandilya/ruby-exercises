def permutations(array)
  return [[]] if array.empty?

  result=[]

  array.each do |element|
    temp=array.reject{|value| value==element}
    smaller = permutations(temp)
    smaller.each do |permutation|
      result.push([element]+permutation)
    end
  end
  result
end
