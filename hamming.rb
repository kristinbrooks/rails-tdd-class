module BioRubyCorp
  class Hamming
    def self.compute(dna_1_string, dna_2_string)
      @dna_1 = Genetics::Strand.new(dna_1_string)
      @dna_2 = Genetics::Strand.new(dna_2_string)
      begin
        InformationTheory.hamming_distance(@dna_1.to_s, @dna_2.to_s)
      rescue InformationTheory::StringsAreNotEqual
        raise ArgumentError
      end
    end
  end

  module Genetics
    class Strand
      def initialize(dna_string)
        @dna_string = dna_string
      end

      def to_s
        @dna_string
      end
    end
  end

  module InformationTheory
    class StringsAreNotEqual < StandardError; end

    def self.hamming_distance(string_1, string_2)
      raise StringsAreNotEqual unless string_1.length.equal?(string_2.length)
      string_1.chars.zip(string_2.chars).count { |l, r| !l.eql?(r) }
    end
  end
end

Hamming = BioRubyCorp::Hamming