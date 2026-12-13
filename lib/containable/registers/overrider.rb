# frozen_string_literal: true

module Containable
  module Registers
    # Allows all or specific keys to be overridden.
    class Overrider < Register
      def initialize(*, only: [], **)
        super(*, **)
        @only = only.map(&:to_s)
      end

      protected

      def check_duplicate key, namespaced_key
        return if only.empty?

        super unless only.include? namespaced_key
      end

      private

      attr_reader :only
    end
  end
end
