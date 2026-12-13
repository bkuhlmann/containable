# frozen_string_literal: true

require "spec_helper"

RSpec.describe Containable::Registers::Overrider do
  subject(:register) { described_class.new }

  describe "#call" do
    before do
      register.call :one, %w[default cache]
      register.call :two, %w[default cache]
    end

    it "overrides keys when allowed is empty" do
      register.call :one, :custom
      register.call :two, :custom

      expect(register.inspect).to include(%("one" => [:custom, :cache], "two" => [:custom, :cache]))
    end

    context "with allowed dependencies" do
      subject(:register) { described_class.new allowed: ["one"] }

      it "overrides allowed key" do
        register.call :one, :custom
        expect(register.inspect).to include(%("one" => [:custom, :cache]))
      end

      it "fails when override isn't allowed" do
        expectation = proc { register.call :two, :test }
        expect(&expectation).to raise_error(KeyError, "Dependency is already registered: :two.")
      end
    end
  end
end
