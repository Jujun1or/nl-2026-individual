def equivalent?(a, b, memo = {})
  key = [a, b]
  return memo[key] if memo.key?(key)
  return memo[key] = (a == b) if a.length != b.length
  return memo[key] = true if a == b
  return memo[key] = false if a.chars.sort != b.chars.sort
  (1...a.length).any? do |i|
    (equivalent?(a[0...i], b[0...i], memo) && equivalent?(a[i..], b[i..], memo)) ||
      (equivalent?(a[0...i], b[-i..], memo) && equivalent?(a[i..], b[0...-i], memo))
  end.tap { |v| memo[key] = v }
end
a, b = ARGV.empty? ? %w[great rgeat] : ARGV
puts "Строка 1: #{a}\nСтрока 2: #{b}\nПреобразование возможно: #{equivalent?(a,b) ? 'да' : 'нет'}"
