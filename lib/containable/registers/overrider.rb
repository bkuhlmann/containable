# frozen_string_literal: true

module Containable
  module Registers
    # Allows all or specific keys to be overridden.
    class Overrider < Register
      def initialize(*, allowed: [], **)
        super(*, **)
        @allowed = allowed
      end

      protected

      def check_duplicate key, namespaced_key
        return if allowed.empty?

        super unless allowed.include? namespaced_key
      end

      private

      attr_reader :allowed
    end
  end
end
