# frozen_string_literal: true

require "spec_helper"

RSpec.describe ReceiptBuilder do
  subject(:builder) { described_class.new }

  describe "#build" do
    it "formats lines, sales taxes, and total" do
      lines = [
        { quantity: 2, description: "book", item_total: 24.98 },
        { quantity: 1, description: "music CD", item_total: 16.49 }
      ]
      result = builder.build(lines: lines, total_tax: 1.50, total: 42.32)
      expect(result).to include("2 book: 24.98")
      expect(result).to include("1 music CD: 16.49")
      expect(result).to include("Sales Taxes: 1.50")
      expect(result).to include("Total: 42.32")
    end
  end
end
