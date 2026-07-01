Scripts, configuration files and documentation (in general) generated at FUNOMICA group within the Bioinformatics and Biostatistics Hub at Institut Pasteur, Paris.

Period of the visiting research agreement: 30/03/2026 - 03/07/2026.

Throughout this period, I learned how to use and run ChIP-R for ATAC-seq data. I conducted several tests on the maestro cluster and identified some considerations to take into account when launching the tool.


# Introduction

ChIP-R is a tool to assess the reproducibility peaks by incorporating information from multiple ChIP-seq/ATAC-seq replicates and "fragmenting" peak locations to better combine the information present across the replicates. It allows to assess more than 2 replicates (IDR only process a maximum of 2 replicates, for example)


# Installation

```         
# load the following modules
module load Python/3.10.13 graalvm/ce-java25-25.0.1 apptainer/1.4.3

# create the environment and activate it
virtualenv ~/chipR
source ~/chipR/bin/activate

# install 
pip install ChIP-R

# to exit the environment
deactivate   

# to activate/load it 
source ~/chipR/bin/activate 

# basic try 
chipr -h
```

# Usage

```         
chipr -i sample1.bed sample2.bed sample3.bed sample4.bed -m 2 -o output_prefix   
```

Where:

-   \- i: input files (narrowPeak, broadPeak, regionPeak format).
    Samples should be the same type (SampleA_rep1, SampleA_rep2, SampleA_rep3)
-   \- o: output filename prefix
-   \- m: minimum peaks between replicates required to form an intersection of the peaks.
    Default: 1.

To check all the available parameters and detailed usage, please type `chipr -h`

# Output

Output files are:
* [NAME]_all.bed
* [NAME]_log.txt
* [NAME]_optimal.bed

"_all.bed" & "_optimal.bed" have the same format (standard peak format for bed files): 

1. Chr: name of the chromosome or scaffold.
2. Start - Start position of the feature in standard chromosomal coordinates (i.e. first base is 0).
3. End - End position of the feature in standard chromosomal coordinates
4. name - Label to be displayed under the feature.
5. score - A score between 0 and 1000. 
6. strand - defined as + (forward) or - (reverse).
7. signalValue: strength of the peak in each replicate (according to the author's article: 10.1016/j.ygeno.2021.04.026) 
8. p-value: statistical estimator
9. q-value: statistical estimator

| chr  | start | end   | name          | score | strand | signalValue | p-value  | q-value  |
|--------|--------|--------|--------|--------|--------|--------|--------|--------|
| chr1 | 9118  | 10409 | T3_peak_87823 | 491   | .      | 15.000000   | 0.113938 | 0.712353 |

_*Example table taken from the original repository of the tool_ (<https://github.com/rhysnewell/ChIP-R>)

ChIP-R uses a binomial test to determine a rank-product p-value. It does so by sorting all peaks by rank-product p-value in ascending order; the binomial test is applied repeatedly, looking at each fragment (forming peak) as if it was a coin toss biased by the rank-product.

Most peak calling tools output a p-value, so authors used this (when applicable) as the score by which peaks are ranked. 

However, there is an optional argument to select the rank method between: signalvalue, pvalue and qvalue.

Having said this:

* **optimal.bed** (*): contains the "optimal" for peaks p < alpha (where alpha is the threshold that uses the binomial test). Moreover, within the file, peaks are classified as "primary_peak" and "secondary_peak" (**), that means:
    - primary_peak: pvalue less than or equal to alpha. 
    - secondary_peak: pvalue greater than alpha. 
		
* **all.bed** (*): contains all peaks regardless of p.


(*) Definition of "optimal" and "all" bed obtained in the supplementary data of the article: https://ars.els-cdn.com/content/image/1-s2.0-S0888754321001531-mmc1.pdf

(**) Info obtained thanks to this issue (https://github.com/rhysnewell/ChIP-R/issues/1), cause this classification is not properly defined in the article or the documentation.


* **log.txt**: contains the following information/format.
    - Number of primary/secondary peaks and total peaks.
    - A table with 3 columns: chromosome, mean peak size, standard deviation of output peaks.


# Examples

Example scripts are available in the [test folder](https://github.com/emesquinas/ChIP-R/blob/master/test/scripts).

# Key considerations

* The [github repository](https://github.com/rhysnewell/ChIP-R) of the tool seems abandoned due:
    - The output that you obtain "theoretically" from the tool, is not the same as the "reality". One person already complained about this in the following issue: https://github.com/rhysnewell/ChIP-R/issues/1
    - The last commit was 5 years ago regardless the author (rhysnewell) is uploading things in his account (in May 2026, he made contributions in private repositories)
    - No issues have been answered (3 open at this moment: in 2021, 2022 and 2024).

Possible reason about the "desertion": it was part of his MSc project and it is not maintained anymore.
* Tool was released in 2020 as preprint, 2021 as an official article.
* In his personal github (https://rhysnewell.github.io/about/) mentions ChIP-R previously starting his PhD.


# Original source and further details

-   <https://github.com/rhysnewell/ChIP-R>

-   Newell R, Pienaar R, Balderson B, Piper M, Essebier A, Bodén M. ChIP-R: Assembling reproducible sets of ChIP-seq and ATAC-seq peaks from multiple replicates.
    Genomics.
    2021 Jul;113(4):1855-1866.
    doi: 10.1016/j.ygeno.2021.04.026.
    Epub 2021 Apr 18.
    PMID: 33878366.

