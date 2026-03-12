# frozen_string_literal: true

# Builds a receipt string from line items and totals.
class ReceiptBuilder


    # @param lines [Array<Hash>] each hash has :quantity, :description, :item_total
    # @param total_tax [Float]
    # @param total [Float]
    # @return [String]
    def build(lines:, total_tax:, total:)
  
      parts = lines.map do |line|
        "#{line[:quantity]} #{line[:description]}: #{format_amount(line[:item_total])}"
      end
  
      parts << "Sales Taxes: #{format_amount(total_tax)}"
      parts << "Total: #{format_amount(total)}"
      parts.join("\n")
      
    end
  
    private
  
    def format_amount(amount)
      format("%.2f", amount.round(2))
    end
  end
  