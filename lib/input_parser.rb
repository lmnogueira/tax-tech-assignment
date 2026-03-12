# frozen_string_literal: true

# Parses a single receipt line into quantity, description, and unit price.
class InputParser

    # @param line [String] one line of basket input
    # @return [Hash] { quantity: Integer, description: String, unit_price: Float }
    def parse_line(line)
      return {} if line.to_s.strip.empty?
  
      # extract the price from the line considering only the last number(s)
      price_str = line[/\d+(?:\.\d{1,2})?\s*$/, 0]&.strip
  
      raise ArgumentError, "Invalid line: could not parse price" unless price_str
  
      # cast the price string to a float
      unit_price = Float(price_str)
  
      # Quantity is the leading integer; rest is description
      match = line.match(/\A(\d+)\s+(.+)\z/)
      raise ArgumentError, "Invalid line: could not parse quantity and description" unless match
  
      # check if the line contains " at "
      unless match[2].include?(" at ")
        raise ArgumentError, "Invalid line: missing ' at '"
      end

      # split the line into parts at the " at " delimiter
      parts = line.split(" at ")

      # clear the price string from the parts, ensuring only the last " at " is removed to avoid splitting the description into multiple parts
      parts.pop
      
      # join the parts to get the description, ensuring only the last " at " is removed to avoid splitting the description into multiple parts
      line_description = parts.join(" at ")
      
      # rest is "quantity description" — split only on first space
      quantity_str, description = line_description.split(" ", 2)
  
      # return the parsed line as a hash
      {
        quantity: match[1].to_i,
        description: description,
        unit_price: unit_price
      }
    end
  
    # @param input [String] full basket (multiple lines)
    # @return [Array<Hash>] array of parsed line hashes
    def parse(input)
      input.to_s.each_line.map(&:strip).reject(&:empty?).map { |line| parse_line(line) }
    end
  end
  