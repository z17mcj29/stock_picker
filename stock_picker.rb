# I've spent a few days working on and studying using two arrays in a method. The previous
# problem that I haven't completed yet needed me to be able to submit an array of words
# and this problem needs me to go over an array with a copy of itself. It's been really
# intriguing learning how to use arrays like this. 

def stock_picker(stock)

  current_price = [0,0,0]
  result_price = [0,0,0]
  

  stock.each_with_index do |val1, ind1|
    stock[ind1..-1].each_with_index do |val2, ind2|
      current_price = [(val2 - val1), ind1, ind2]
      next if current_price[1] == current_price[2] # I believe this will prevent me from calling the final entry because you can't buy and sell with no days left.
      result_price = current_price if current_price[0] > result_price[0]     
    end
  end
  print result_price
end







print stock_picker([17,3,6,9,15,8,6,1,10])