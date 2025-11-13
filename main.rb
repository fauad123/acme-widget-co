require_relative "lib/basket"

def show_total(products)
  basket = Basket.new
  products.each { |code| basket.add(code) }
  puts "#{products.join(', ')} => $#{format('%.2f', basket.total)}"
end

show_total(%w[B01 G01])
show_total(%w[R01 R01])
show_total(%w[R01 G01])
show_total(%w[B01 B01 R01 R01 R01])
show_total(%w[X99 B01 R01 R01 R01])
