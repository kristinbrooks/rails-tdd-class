class Hamming
  def self.compute(dna_1_string, dna_2_string)
    raise ArgumentError if ! (dna_1_string.length.equal?(dna_2_string.length))
    dna_1_string.chars.zip(dna_2_string.chars).count{|l, r| ! l.eql?(r)}
  end
end
