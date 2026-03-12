# frozen_string_literal: true

require "spec_helper"

RSpec.describe ItemTaxCalculator do
  describe ".round_up_to_nearest_05" do
    it "rounds 1.499 up to 1.50" do
      expect(described_class.round_up_to_nearest_05(1.499)).to eq(1.5)
    end

    it "rounds 2.375 up to 2.40" do
      expect(described_class.round_up_to_nearest_05(2.375)).to eq(2.4)
    end

    it "leaves 1.50 as 1.50" do
      expect(described_class.round_up_to_nearest_05(1.5)).to eq(1.5)
    end

    it "returns 0 for zero" do
      expect(described_class.round_up_to_nearest_05(0)).to eq(0.0)
    end
  end

  describe "#item_totals" do
    subject(:calculator) { described_class.new }

    it "applies no tax for exempt, non-imported item" do
      result = calculator.item_totals(quantity: 2, unit_price: 12.49, exempt: true, imported: false)
      expect(result[:item_tax]).to eq(0)
      expect(result[:item_total]).to eq(24.98)
    end

    it "applies basic tax only for non-exempt, non-imported" do
      result = calculator.item_totals(quantity: 1, unit_price: 14.99, exempt: false, imported: false)
      expect(result[:item_tax]).to eq(1.50)
      expect(result[:item_total]).to eq(16.49)
    end

    it "applies import tax only for exempt, imported" do
      result = calculator.item_totals(quantity: 1, unit_price: 10.00, exempt: true, imported: true)
      expect(result[:item_tax]).to eq(0.50)
      expect(result[:item_total]).to eq(10.50)
    end

    it "applies both taxes for non-exempt, imported" do
      result = calculator.item_totals(quantity: 1, unit_price: 47.50, exempt: false, imported: true)
      expect(result[:item_tax]).to eq(7.15)
      expect(result[:item_total]).to eq(54.65)
    end
  end
end
