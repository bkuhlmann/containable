# frozen_string_literal: true

require "spec_helper"

RSpec.describe Containable::Registers::Overrider do
  subject(:register) { described_class.new }

  describe "#call" do
    before do
      register.call :one, %w[default cache]
      register.call :two, %w[default cache]
    end

    it "overrides all keys by default" do
      register.call :one, :custom
      register.call :two, :custom

      expect(register.inspect).to include(%("one" => [:custom, :cache], "two" => [:custom, :cache]))
    end

    it "overrides with only symbol keys" do
      register = described_class.new only: [:one]
      register.call :one, :custom

      expect(register.inspect).to include(%("one" => [:custom, :cache]))
    end

    it "overrides with only string keys" do
      register = described_class.new only: ["one"]
      register.call :one, :custom

      expect(register.inspect).to include(%("one" => [:custom, :cache]))
    end

    context "with only specific keys" do
      subject(:register) { described_class.new only: [:one] }

      it "overrides allowed key" do
        register.call :one, :custom
        expect(register.inspect).to include(%("one" => [:custom, :cache]))
      end

      it "fails when key isn't allowed" do
        expectation = proc { register.call :two, :test }
        expect(&expectation).to raise_error(KeyError, "Dependency is already registered: :two.")
      end
    end
  end
end
