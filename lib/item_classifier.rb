# frozen_string_literal: true

# Classifies an item description for tax rules: exempt (books, food, medical)
# and imported. Used to decide basic sales tax and import duty.
class ItemClassifier
    # Keywords that indicate exemption from basic sales tax (books, food, medical).
    EXEMPT_KEYWORDS = %w[book chocolate pills].freeze
  
    # @param description [String] item description
    # @return [Hash] { exempt: Boolean, imported: Boolean }
    def classify(description)
      d = description.to_s
      {
        exempt: exempt?(d),
        imported: imported?(d)
      }
    end
  
    private
  
    def exempt?(description)
      lower = description.downcase
      EXEMPT_KEYWORDS.any? { |kw| lower.include?(kw) }
    end
  
    def imported?(description)
      description.include?("imported")
    end
  end
  