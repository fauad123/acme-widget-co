# frozen_string_literal: true

require "bigdecimal"

class ProductCatalog
  def initialize(catalog)
    @catalog = catalog
  end

  def self.default
    new(
      "R01" => BigDecimal("32.95"),
      "G01" => BigDecimal("24.95"),
      "B01" => BigDecimal("7.95")
    )
  end

  def price(code)
    @catalog.fetch(code) do
      raise ArgumentError, "Unknown product code: #{code}"
    end
  end
end
