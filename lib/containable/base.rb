# frozen_string_literal: true

require "concurrent/hash"

module Containable
  # The base register and resolver class.
  class Base
    def self.with **keywords
      @keywords = keywords
      self
    end

    def self.keywords = (@keywords ||= {}).dup.tap { @keywords.clear }

    def initialize dependencies = Concurrent::Hash.new
      @dependencies = dependencies
    end

    def call
      fail AbstractMethodError,
           "`#{self.class}##{__method__} #{method(__method__).parameters}` must be implemented."
    end

    protected

    attr_reader :dependencies
  end
end
