#!/usr/bin/env ruby
gem 'minitest', '>= 5.0.0'
require 'minitest/autorun'
require_relative 'hamming'

class ProteinTest < Minitest::Test
  # These commented things would be needed if I had mutant
  # def self.cover_expression
  #   "BioRubyCorp"
  # end

end