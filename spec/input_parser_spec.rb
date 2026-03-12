# frozen_string_literal: true

require "spec_helper"

RSpec.describe InputParser do
  subject(:parser) { described_class.new }

  describe "#parse_line" do
    it "parses quantity, description, and unit price" do
      result = parser.parse_line("2 book at 12.49")
      expect(result).to eq(quantity: 2, description: "book", unit_price: 12.49)
    end

    it "parses imported and multi-word description" do
      result = parser.parse_line("1 imported bottle of perfume at 47.50")
      expect(result).to eq(
        quantity: 1,
        description: "imported bottle of perfume",
        unit_price: 47.50
      )
    end

    it "raises on missing ' at '" do
      expect { parser.parse_line("2 book 12.49") }.to raise_error(ArgumentError, /missing ' at '/)
    end

    it "raises on invalid price" do
      expect { parser.parse_line("2 book at wrong price format") }.to raise_error(ArgumentError)
    end
  end

  describe "#parse" do
    it "parses multiple lines" do
      input = <<~INPUT
        2 book at 12.49
        1 music CD at 14.99
      INPUT
      result = parser.parse(input)
      expect(result.size).to eq(2)
      expect(result[0]).to eq(quantity: 2, description: "book", unit_price: 12.49)
      expect(result[1]).to eq(quantity: 1, description: "music CD", unit_price: 14.99)
    end

    it "validates empty lines" do
      input = "2 book at 12.49\n\n1 music CD at 14.99"
      result = parser.parse(input)
      expect(result.size).to eq(2)
    end

    it "validates empty input" do
      input = ""
      result = parser.parse(input)
      expect(result.size).to eq(0)
    end
  end
end
