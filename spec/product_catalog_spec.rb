# frozen_string_literal: true

require_relative "../lib/product_catalog"

RSpec.describe ProductCatalog do
  let(:catalog) { ProductCatalog.default }

  describe ".default" do
    it "creates a catalog with correct default products and prices" do
      expect(catalog.price("R01")).to eq BigDecimal("32.95")
      expect(catalog.price("G01")).to eq BigDecimal("24.95")
      expect(catalog.price("B01")).to eq BigDecimal("7.95")
    end
  end

  describe "#price" do
    it "returns correct prices for valid product codes" do
      expect(catalog.price("R01")).to eq BigDecimal("32.95")
    end

    it "raises ArgumentError for unknown product code" do
      expect { catalog.price("X99") }.to raise_error(ArgumentError, "Unknown product code: X99")
    end
  end
end