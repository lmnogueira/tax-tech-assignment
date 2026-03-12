# frozen_string_literal: true

# Calculates the tax for a single item based on the quantity, unit price, exempt status, and imported status.
class ItemTaxCalculator
    BASIC_RATE = 0.10
    IMPORT_RATE = 0.05
    ROUNDING_STEP = 0.05
  
    # Rounds amount up to the nearest 0.05.
    # @param amount [Float]
    # @return [Float]
    def self.round_up_to_nearest_05(amount)
      return 0.0 if amount <= 0
      number_of_steps = (1.0/ROUNDING_STEP) # 20 for 0.05, 100 for 0.01, etc.

      (amount * number_of_steps).ceil / number_of_steps
    end
  
    # @param quantity [Integer]
    # @param unit_price [Float]
    # @param exempt [Boolean]
    # @param imported [Boolean]
    # @return [Hash] { item_total: Float, item_tax: Float }
    def item_totals(quantity:, unit_price:, exempt:, imported:)
      basic_rate_per_unit = exempt ? 0.0 : self.class.round_up_to_nearest_05(unit_price * BASIC_RATE)
      import_rate_per_unit = imported ? self.class.round_up_to_nearest_05(unit_price * IMPORT_RATE) : 0.0
      total_tax_per_unit = basic_rate_per_unit + import_rate_per_unit
      item_tax = (quantity * total_tax_per_unit).round(2)
      item_total = (quantity * unit_price + item_tax).round(2)
      { item_total: item_total, item_tax: item_tax }
    end
  end
  