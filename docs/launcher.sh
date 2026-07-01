#!/bin/bash


input_files_SampleA='path/to/list_of_SamplesA.txt'

output_prefix_Day0_Ctrl='SampleA'

min_entries_1=1
min_entries_2=2
min_entries_3=3

# Launch ChIP-R

output_folder_SampleA='path/to/your/results/folder/SampleA/'
mkdir -p $output_folder_SampleA

sbatch --parsable script_ChIP-R.sh $output_folder_SampleA $input_files_SampleA $output_prefix_Day0_Ctrl $min_entries_1
