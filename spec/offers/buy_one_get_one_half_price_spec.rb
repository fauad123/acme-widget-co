# frozen_string_literal: true

require_relative "../../lib/offers/buy_one_get_one_half_price"
require_relative "../../lib/product_catalog"

RSpec.describe Offers::BuyOneGetOneHalfPrice do
  let(:catalog) { ProductCatalog.default }
  let(:offer) { described_class.new("R01") }

  describe "#discount" do
    it "returns zero discount for no qualifying items" do
      expect(offer.discount([], catalog)).to eq BigDecimal("0")
      expect(offer.discount(%w[R01], catalog)).to eq BigDecimal("0")
    end

    it "applies half price discount for pairs" do
      items = %w[R01 R01]
      # Red widget is $32.95, half price is $16.48 (rounded up)
      expect(offer.discount(items, catalog)).to eq BigDecimal("16.48")
    end

    it "applies discount to multiple pairs correctly" do
      items = %w[R01 R01 R01 R01]
      # Two pairs qualify for discount
      expect(offer.discount(items, catalog)).to eq BigDecimal("32.96")
    end

    it "works with different product codes" do
      offer = described_class.new("G01")
      items = %w[G01 G01]
      # Green widget is $24.95, half price is $12.48 (rounded up)
      expect(offer.discount(items, catalog)).to eq BigDecimal("12.48")
    end
  end
end