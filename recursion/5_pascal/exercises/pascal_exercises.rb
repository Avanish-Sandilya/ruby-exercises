def pascal(row_number)
  return [1] if row_number == 1

  previous_row = pascal(row_number - 1)

  new_row = [1]

  previous_row.each_cons(2) do |a, b|
    new_row << a + b
  end

  new_row << 1

  new_row
end