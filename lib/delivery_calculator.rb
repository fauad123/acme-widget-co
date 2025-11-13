# frozen_string_literal: true

require "bigdecimal"

class DeliveryCalculator
  def initialize(rules)
    @rules = rules.sort_by { |rule| -rule[:threshold] }
  end

  def fee_for(subtotal)
    rule = @rules.find { |r| subtotal >= r[:threshold] }

    rule ? rule[:fee] : @rules.last[:fee]
  end

  def self.default
    new([
      { threshold: 0,  fee: BigDecimal("4.95") },
      { threshold: 50, fee: BigDecimal("2.95") },
      { threshold: 90, fee: BigDecimal("0") }
    ])
  end
end
