# frozen_string_literal: true

require_relative "../lib/basket"

RSpec.describe Basket do
  let(:basket) { Basket.new }

  describe "#add" do
    it "adds valid products and returns true" do
      result = basket.add("R01")
      expect(result).to be true
    end

    it "rejects invalid products and returns false" do
      result = basket.add("X99")
      expect(result).to be false
    end
  end

  describe "#total" do
    context "with the provided test cases" do
      it "calculates B01, G01 total as $37.85" do
        basket.add("B01")
        basket.add("G01")
        expect(basket.total).to eq 37.85
      end

      it "calculates R01, R01 total as $54.37 (with offer)" do
        basket.add("R01")
        basket.add("R01")
        expect(basket.total).to eq 54.37
      end

      it "calculates R01, G01 total as $60.85" do
        basket.add("R01")
        basket.add("G01")
        expect(basket.total).to eq 60.85
      end

      it "calculates B01, B01, R01, R01, R01 total as $98.27" do
        basket.add("B01")
        basket.add("B01")
        basket.add("R01")
        basket.add("R01")
        basket.add("R01")
        expect(basket.total).to eq 98.27
      end
    end

    context "with delivery charge logic" do
      it "applies correct delivery charges for each tier" do
        # Under $50: $4.95 delivery
        basket_under_50 = Basket.new
        basket_under_50.add("B01")
        expect(basket_under_50.total).to eq 12.90

        # $50-89: $2.95 delivery
        basket_mid = Basket.new
        basket_mid.add("R01")
        basket_mid.add("G01")
        expect(basket_mid.total).to eq 60.85

        # $90+: Free delivery
        basket_free = Basket.new(offer_rules: [])
        basket_free.add("R01")
        basket_free.add("R01")
        basket_free.add("G01")
        expect(basket_free.total).to eq 90.85
      end
    end

    context "with red widget offer" do
      it "applies discount for pairs of red widgets" do
        basket.add("R01")
        basket.add("R01")
        expect(basket.total).to eq 54.37
      end

      it "applies discount to multiple pairs correctly" do
        basket.add("R01")
        basket.add("R01")
        basket.add("R01")
        basket.add("R01")
        expect(basket.total).to eq 98.84
      end
    end
  end
end