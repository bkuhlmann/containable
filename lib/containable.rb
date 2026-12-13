# frozen_string_literal: true

require "containable/base"
require "containable/builder"
require "containable/register"
require "containable/registers/overrider"
require "containable/resolver"

# Main namespace.
module Containable
  def self.extended descendant
    super
    descendant.extend Builder.new
  end

  def self.[](register: Register, resolver: Resolver) = Builder.new(register:, resolver:)
end
