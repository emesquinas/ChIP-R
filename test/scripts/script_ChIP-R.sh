#!/usr/bin/bash
#SBATCH --job-name=ChIP-R
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=24:00:00
#SBATCH -p hubbioit
#SBATCH -A hubbioit
#SBATCH --output=logs/ChIP-R_%A.out
#SBATCH --error=logs/ChIP-R_%A.err
#SBATCH --mail-type=end,fail
#SBATCH --mail-user=eva.esquinas-roman@pasteur.fr

output_folder=$1
input_files=$2
output_prefix=$3
min_entries=$4


cd $output_folder

module load Python/3.10.13 graalvm/ce-java25-25.0.1 apptainer/1.4.3
source ~/chipR/bin/activate  # to activate environment

chipr -i $(cat $input_files) -o $output_prefix -m $min_entries --rankmethod 'qvalue' --alpha 0.05 


