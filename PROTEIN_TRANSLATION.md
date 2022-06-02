From:    Jane
To:      You
Subject: New requirements ASAP


Hello!

Thanks for finishing the previous requirements!
The code looks good and it's great that you're keeping the 100%
mutation coverage. Keep it like that!

Our company is growing and we need even more things to do in even
shorter time... There's certain stuff I meant to do, but my tasks
list is too big for now. The features you were implementing (hamming,
nucleotide count) were meant to be used in my webapp.

The thing is, I don't have time to implement this web app. I know that You
know Rails - could you please take care of it?
We just need to enable our scientists to calculate hamming distance and the 
nucleotide count, so I imagine we need two forms for that.

There's another thing they need to have: the protein translation.
As usual, Mary, one of our scientists prepared a specification.
This time, I'm not even able to prepare you the tests for that. I'm sure
you'll manage it somehow anyway!

Good luck!

Cheers,
Jane

# Protein Translation

Write a program that will translate RNA sequences into proteins.

Lets write a program that will translate RNA sequences into proteins.
http://en.wikipedia.org/wiki/Translation_(biology)

RNA can be broken into three nucleotide sequences called codons, 
and then translated to a polypeptide like so:

RNA: `"AUGUUUUCU"` => translates to

Codons: `"AUG", "UUU", "UCU"`
=> which become a polypeptide with the following sequence =>

Protein: `"Methionine", "Phenylalanine", "Serine"`

There are 64 codons which in turn correspond to 20 amino acids;
however, all of the codon sequences and resulting amino acids are not important
here.

There are also four terminating codons (also known as 'STOP' codons);
if any of these codons are encountered (by the ribosome),
all translation ends and the protein is terminated.

All subsequent codons after are ignored, like this:

RNA: `"AUGUUUUCUUAAAUG"` =>

Codons: `"Methionine", "Phenylalanine", "Serine"`

Note the stop codon terminates the translation and the final methionine
is not translated into the protein sequence.

Below are the codons and resulting Amino Acids needed for the exercise.

| Codon              | Protein       |
|:-------------------|:--------------|
| AUG                | Methionine    |
| UUU, UUC           | Phenylalanine |
| UUA, UUG           | Leucine       |
| UCU, UCC, UCA, UCG | Serine        |
| UAU, UAC           | Tyrosine      |
| UGU, UGC           | Cysteine      |
| UGG                | Tryptophan    |
| UAA, UAG, UGA      | STOP          |
