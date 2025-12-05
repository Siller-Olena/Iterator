class EvenIterator
  include Enumerable 

  def initialize(array)
    @data = array
  end
  def each
    @data.each do |number|
      # yield передає число назовні тільки якщо воно парне
      yield number if number.even?
    end
  end
end

# --- ДЕМОНСТРАЦІЯ ---

numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
iterator = EvenIterator.new(numbers)

puts "--- Тільки парні числа ---"
iterator.each do |n|
  puts "Число: #{n}"
end

# Завдяки 'include Enumerable' я тепер можу робити круті речі:
puts "\n--- Додаткові можливості (Bonus) ---"
puts "Чи є тут число 4? #{iterator.include?(4)}"
puts "Перші два парних: #{iterator.take(2).inspect}"
puts "Сума всіх парних чисел: #{iterator.sum}"
