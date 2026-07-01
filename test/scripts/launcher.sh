#!/bin/bash


input_files_Day0_Ctrl='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Scripts/ChIP-R/input_samples_Day0_Controls.txt'
input_files_Day2_Ctrl='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Scripts/ChIP-R/input_samples_Day2_Controls.txt'
input_files_Day6_Ctrl='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Scripts/ChIP-R/input_samples_Day6_Controls.txt'
input_files_Day2_F='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Scripts/ChIP-R/input_samples_Day2_Flagellin.txt'
input_files_Day6_F='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Scripts/ChIP-R/input_samples_Day6_Flagellin.txt'        

output_prefix_Day0_Ctrl='Day0_Ctrl'
output_prefix_Day2_Ctrl='Day2_Ctrl'
output_prefix_Day6_Ctrl='Day6_Ctrl'
output_prefix_Day2_F='Day2_F'
output_prefix_Day6_F='Day6_F'

min_entries_1=1
min_entries_2=2
min_entries_3=3

########################################
# Trial 1: Control/Flagellin -- m = 1 
########################################

# Day 0 Ctrl
output_folder_Day0_Ctrl_trial1='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_1/Day0_Ctrl/'
mkdir -p $output_folder_Day0_Ctrl_trial1

sbatch --parsable script_ChIP-R.sh $output_folder_Day0_Ctrl_trial1 $input_files_Day0_Ctrl $output_prefix_Day0_Ctrl $min_entries_1


# Day 2 Ctrl
output_folder_Day2_Ctrl_trial1='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_1/Day2_Ctrl/'
mkdir -p $output_folder_Day2_Ctrl_trial1

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_Ctrl_trial1 $input_files_Day2_Ctrl $output_prefix_Day2_Ctrl $min_entries_1


# Day 6 Ctrl
output_folder_Day6_Ctrl_trial1='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_1/Day6_Ctrl/'
mkdir -p $output_folder_Day6_Ctrl_trial1

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_Ctrl_trial1 $input_files_Day6_Ctrl $output_prefix_Day6_Ctrl $min_entries_1


# Day 2 Flagellin
output_folder_Day2_F_trial1='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_1/Day2_F/'
mkdir -p $output_folder_Day2_F_trial1

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_F_trial1 $input_files_Day2_F $output_prefix_Day2_F $min_entries_1


# Day 6 Flagellin
output_folder_Day6_F_trial1='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_1/Day6_F/'
mkdir -p $output_folder_Day6_F_trial1

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_F_trial1 $input_files_Day6_F $output_prefix_Day6_F $min_entries_1



########################################
# Trial 2: Control/Flagellin -- m = 2 
########################################

# Day 0 Ctrl
output_folder_Day0_Ctrl_trial2='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_2/Day0_Ctrl/'
mkdir -p $output_folder_Day0_Ctrl_trial2

sbatch --parsable script_ChIP-R.sh $output_folder_Day0_Ctrl_trial2 $input_files_Day0_Ctrl $output_prefix_Day0_Ctrl $min_entries_2


# Day 2 Ctrl
output_folder_Day2_Ctrl_trial2='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_2/Day2_Ctrl/'
mkdir -p $output_folder_Day2_Ctrl_trial2

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_Ctrl_trial2 $input_files_Day2_Ctrl $output_prefix_Day2_Ctrl $min_entries_2


# Day 6 Ctrl
output_folder_Day6_Ctrl_trial2='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_2/Day6_Ctrl/'
mkdir -p $output_folder_Day6_Ctrl_trial2

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_Ctrl_trial2 $input_files_Day6_Ctrl $output_prefix_Day6_Ctrl $min_entries_2


# Day 2 Flagellin
output_folder_Day2_F_trial2='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_2/Day2_F/'
mkdir -p $output_folder_Day2_F_trial2

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_F_trial2 $input_files_Day2_F $output_prefix_Day2_F $min_entries_2


# Day 6 Flagellin
output_folder_Day6_F_trial2='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_2/Day6_F/'
mkdir -p $output_folder_Day6_F_trial2

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_F_trial2 $input_files_Day6_F $output_prefix_Day6_F $min_entries_2




########################################
# Trial 3: Control/Flagellin -- m = 3 
########################################

# Day 0 Ctrl
output_folder_Day0_Ctrl_trial3='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_3/Day0_Ctrl/'
mkdir -p $output_folder_Day0_Ctrl_trial3

sbatch --parsable script_ChIP-R.sh $output_folder_Day0_Ctrl_trial3 $input_files_Day0_Ctrl $output_prefix_Day0_Ctrl $min_entries_3


# Day 2 Ctrl
output_folder_Day2_Ctrl_trial3='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_3/Day2_Ctrl/'
mkdir -p $output_folder_Day2_Ctrl_trial3

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_Ctrl_trial3 $input_files_Day2_Ctrl $output_prefix_Day2_Ctrl $min_entries_3


# Day 6 Ctrl
output_folder_Day6_Ctrl_trial3='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_3/Day6_Ctrl/'
mkdir -p $output_folder_Day6_Ctrl_trial3

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_Ctrl_trial3 $input_files_Day6_Ctrl $output_prefix_Day6_Ctrl $min_entries_3


# Day 2 Flagellin
output_folder_Day2_F_trial3='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_3/Day2_F/'
mkdir -p $output_folder_Day2_F_trial3

sbatch --parsable script_ChIP-R.sh $output_folder_Day2_F_trial3 $input_files_Day2_F $output_prefix_Day2_F $min_entries_3


# Day 6 Flagellin
output_folder_Day6_F_trial3='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_3/Day6_F/'
mkdir -p $output_folder_Day6_F_trial3

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_F_trial3 $input_files_Day6_F $output_prefix_Day6_F $min_entries_3



########################################
# Trial 4: Control -- m = 1 
########################################

# Day 6 Ctrl
output_folder_Day6_Ctrl_trial4='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_4/Day6_Ctrl/'
mkdir -p $output_folder_Day6_Ctrl_trial4

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_Ctrl_trial4 $input_files_Day6_Ctrl $output_prefix_Day6_Ctrl $min_entries_1




########################################
# Trial 5: Control -- m = 2 
########################################

# Day 6 Ctrl
output_folder_Day6_Ctrl_trial5='/pasteur/appa/homes/eesquina/BioIT/19721_Esquinas/Results/GSE227261_ATACseq/ChIP-R/Trial_5/Day6_Ctrl/'
mkdir -p $output_folder_Day6_Ctrl_trial5

sbatch --parsable script_ChIP-R.sh $output_folder_Day6_Ctrl_trial5 $input_files_Day6_Ctrl $output_prefix_Day6_Ctrl $min_entries_2
