# frozen_string_literal: true

class Receipt
    def initialize(
      parser: InputParser.new,
      classifier: ItemClassifier.new,
      tax_calculator: ItemTaxCalculator.new,
      receipt_builder: ReceiptBuilder.new
    )
      @parser = parser
      @classifier = classifier
      @tax_calculator = tax_calculator
      @receipt_builder = receipt_builder
    end
  
    # @param input [String] basket input (multi-line)
    # @return [String] formatted receipt
    def generate(input)
      parsed = @parser.parse(input)
      
      
      # process each item in the parsed input
      lines = parsed.map { |item| process_line(item) }

      # calculate the total tax and total for the lines
      total_tax = lines.sum { |l| l[:item_tax] }
      total = lines.sum { |l| l[:item_total] }

      # build the receipt to print
      @receipt_builder.build(lines: lines, total_tax: total_tax, total: total)
    end
  
    private
  
    def process_line(item)
      classification = @classifier.classify(item[:description])
      totals = @tax_calculator.item_totals(
        quantity: item[:quantity],
        unit_price: item[:unit_price],
        exempt: classification[:exempt],
        imported: classification[:imported]
      )
      {
        quantity: item[:quantity],
        description: item[:description],
        item_total: totals[:item_total],
        item_tax: totals[:item_tax]
      }
    end
  end
  