# frozen_string_literal: true

require "spec_helper"

RSpec.describe Containable::Base do
  subject(:base) { described_class.new }

  describe ".with" do
    it "stores keywords" do
      described_class.with one: 1, two: 2
      expect(described_class.keywords).to eq(one: 1, two: 2)
    end

    it "answers itself" do
      expect(described_class.with).to eq(described_class)
    end
  end

  describe ".keywords" do
    it "answers keywords when defined" do
      described_class.with one: 1, two: 2
      expect(described_class.keywords).to eq(one: 1, two: 2)
    end

    it "answers empty hash when nothing is defined" do
      expect(described_class.keywords).to eq({})
    end

    it "clears after use" do
      described_class.with one: 1, two: 2
      described_class.keywords

      expect(described_class.keywords).to eq({})
    end
  end

  describe "#call" do
    it "fails when not implemented" do
      expectation = proc { base.call }

      expect(&expectation).to raise_error(
        AbstractMethodError,
        "`Containable::Base#call []` must be implemented."
      )
    end
  end
end
