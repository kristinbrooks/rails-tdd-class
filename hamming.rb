module BioRubyCorp
  class Hamming
    def self.compute(dna_1_string, dna_2_string)
      begin
        @dna_1 = Genetics::DNAStrand.new(dna_1_string)
        @dna_2 = Genetics::DNAStrand.new(dna_2_string)
        InformationTheory.hamming_distance(@dna_1.to_s, @dna_2.to_s)
      rescue Genetics::WrongNucleotide
        raise ArgumentError
      rescue InformationTheory::StringsAreNotEqual
        raise ArgumentError
      end
    end
  end

  class Nucleotide
    def self.from_dna(dna_string)
      DNAStrand.new(dna_string)
    end
  end

  class DNAStrand
    def initialize(dna_string)
      begin
        @dna_strand = Genetics::DNAStrand.new(dna_string)
      rescue Genetics::WrongNucleotide
        raise ArgumentError
      end
    end

    def count(nucleotide_char)
      @dna_strand.count(nucleotide_char)
    end

    def histogram
      @dna_strand.histogram
    end
  end

  module Genetics
    class WrongNucleotide < StandardError; end

    class DNAStrand
      def initialize(dna_string)
        raise WrongNucleotide unless dna_string.chars.all? { |char| %w[A T C G].include?(char) }
        @dna_string = dna_string
      end

      def to_s
        @dna_string
      end

      def count(nucleotide_char)
        @dna_string.chars.count {|char| char.eql?(nucleotide_char)}
      end

      def histogram
        Hash[%w[A T C G].map {|char| [char, count(char)]}]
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
Nucleotide = BioRubyCorp::Nucleotide