# frozen_string_literal: true

require "bigdecimal"

module Offers
  class BuyOneGetOneHalfPrice
    def initialize(product_code)
      @product_code = product_code
    end

    def discount(items, catalog)
      count = items.count { |code| code == @product_code }
      pairs = count / 2
      return BigDecimal("0") if pairs.zero?

      full_price = catalog.price(@product_code)

      # Half price per qualifying item, rounded to 2dp (e.g. 32.95 / 2 = 16.48)
      half_price = (full_price / 2).round(2, BigDecimal::ROUND_HALF_UP)

      half_price * pairs
    end
  end
end
