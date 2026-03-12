# frozen_string_literal: true

require "spec_helper"

RSpec.describe Receipt do
  subject(:receipt) { described_class.new }

  # Mirror test cases from assignment instructions
  describe "generates receipt matching spec outputs" do
    it "Output 1" do
      input = File.read("spec/fixtures/basket1.txt")
      expected = File.read("spec/fixtures/basket1-output.txt")

      expect(receipt.generate(input)).to eq(expected)
    end

    it "Output 2" do
      input = File.read("spec/fixtures/basket2.txt")
      expected = File.read("spec/fixtures/basket2-output.txt")
      expect(receipt.generate(input)).to eq(expected)
    end

    it "Output 3" do
      input = File.read("spec/fixtures/basket3.txt")
      expected = File.read("spec/fixtures/basket3-output.txt")
      expect(receipt.generate(input)).to eq(expected)
    end
  end

  describe "validatescomposition and injection of dependencies" do
    it "uses injected dependencies" do
      parser = InputParser.new
      classifier = ItemClassifier.new
      tax_calculator = ItemTaxCalculator.new
      receipt_builder = ReceiptBuilder.new
      receipt = described_class.new(
        parser: parser,
        classifier: classifier,
        tax_calculator: tax_calculator,
        receipt_builder: receipt_builder
      )
      input = "1 book at 10.00"
      expected = <<~OUTPUT.strip
        1 book: 10.00
        Sales Taxes: 0.00
        Total: 10.00
      OUTPUT
      expect(receipt.generate(input)).to eq(expected)
    end
  end
end
