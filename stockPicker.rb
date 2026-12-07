# ruby stock-picker/stockPicker.rb
def stock_picker(prices) 
  highest_yield = 0
  index_of_bought = 0
  index_of_sold = 0
  prices.each_with_index do |price, day|
    prices.each_with_index do |to_compare, index|
      if index > day && to_compare > price
        if highest_yield < to_compare - price
          highest_yield = to_compare - price
          index_of_bought = day
          index_of_sold = index
        end
      end
    end
  end
  p [index_of_bought, index_of_sold]
end

