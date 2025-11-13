# frozen_string_literal: true

require_relative "../lib/delivery_calculator"

RSpec.describe DeliveryCalculator do
  let(:calculator) { DeliveryCalculator.default }

  describe "#fee_for" do
    it "charges $4.95 for orders under $50" do
      expect(calculator.fee_for(BigDecimal("49.99"))).to eq BigDecimal("4.95")
    end

    it "charges $2.95 for orders $50 to under $90" do
      expect(calculator.fee_for(BigDecimal("50"))).to eq BigDecimal("2.95")
      expect(calculator.fee_for(BigDecimal("89.99"))).to eq BigDecimal("2.95")
    end

    it "charges $0 for orders $90 and above" do
      expect(calculator.fee_for(BigDecimal("90"))).to eq BigDecimal("0")
      expect(calculator.fee_for(BigDecimal("100"))).to eq BigDecimal("0")
    end
  end
end