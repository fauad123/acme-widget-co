# frozen_string_literal: true

require "bigdecimal"
require_relative "product_catalog"
require_relative "delivery_calculator"
require_relative "offers/buy_one_get_one_half_price"

class Basket
  def initialize(
    catalog: ProductCatalog.default,
    delivery_calculator: DeliveryCalculator.default,
    offer_rules: [Offers::BuyOneGetOneHalfPrice.new("R01")]
  )
    @catalog = catalog
    @delivery_calculator = delivery_calculator
    @offer_rules = offer_rules
    @items = []
  end

  def add(product_code)
    @catalog.price(product_code)
    @items << product_code
    true
  rescue ArgumentError => e
    warn "Error: #{e.message}"
    false
  end

  # Returns a Float like 54.37
  def total
    subtotal = calculate_subtotal
    discount = apply_offers
    after_discount = subtotal - discount
    delivery = @delivery_calculator.fee_for(after_discount)
    gross_total = after_discount + delivery

    gross_total.round(2, BigDecimal::ROUND_HALF_UP).to_f
  end

  private

  def calculate_subtotal
    @items.inject(BigDecimal("0")) do |sum, code|
      sum + @catalog.price(code)
    end
  end

  def apply_offers
    @offer_rules.inject(BigDecimal("0")) do |sum, offer|
      sum + offer.discount(@items, @catalog)
    end
  end
end
