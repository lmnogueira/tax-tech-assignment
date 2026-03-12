# frozen_string_literal: true

require "spec_helper"

RSpec.describe ItemClassifier do
  subject(:item_classifier) { described_class.new }

  describe "#classify" do
    it "flags book as exempt and not imported" do
      expect(item_classifier.classify("book")).to eq(exempt: true, imported: false)
    end

    it "flags chocolate bar as exempt" do
      expect(item_classifier.classify("chocolate bar")).to eq(exempt: true, imported: false)
    end

    it "flags headache pills as exempt" do
      expect(item_classifier.classify("packet of headache pills")).to eq(exempt: true, imported: false)
    end

    it "flags music CD as not exempt" do
      expect(item_classifier.classify("music CD")).to eq(exempt: false, imported: false)
    end

    it "flags imported box of chocolates as exempt and imported" do
      expect(item_classifier.classify("imported box of chocolates")).to eq(exempt: true, imported: true)
    end

    it "flags imported bottle of perfume as not exempt and imported" do
      expect(item_classifier.classify("imported bottle of perfume")).to eq(exempt: false, imported: true)
    end
  end
end
