#!/usr/env bash
## checkin for lib in all envs 

#for env in $(conda env list | awk '{print $1}'| grep -v '#') ; do
#	echo "Processing '${env}' "
#	results=$(conda run -n "${env}" which datasets 2>/dev/null)
#	if [ -n "${results}" ] ; then
#		echo " '${env}' has datasets in '${results}' "
#	fi 
#done

base="/home/ndono_school/Downloads/bioinformatics/pangenomes"


# getting fna files of interest
cd ${base}/data/genome

			
#for i in $(awk '{print $3}' ${base}/scripts/stap_Ag.txt); do 
#	echo "Processing '${i}'"
#	if [ -d "${i}/ncbi_dataset" ]; then
#		mkdir -p "${i}"
#		mv ${i}/ncbi_dataset/data/*/*.fna "${i}" 2>/dev/null
#	else
#		echo "Missing '${i}'"
#	fi
#done

# from each we get only one fna 


#move all faa file into one faa file


# adding strain name to faa
# process each faa file
#for file in *.faa; do
#    echo "Processing ${file}"

    # extract strain name (A909, 515, etc.)
#    name=$(basename "${file}" | cut -d '_' -f3)

    # add strain name to FASTA headers
#    sed -i "s/^>/>${name}|/" "${file}"

#done
# adding strain name to faa

# functional annotation
cd ${base}/results

cat mini_genome.faa | grep '>' | cut -d' ' -f2- | sort | uniq | while read function
do 
grep ${function} mini_genome.faa | cut -d'>' -f2 | while read name
do 
family=$(grep "${name}" 'pangenome_families (1).csv' | cut -d',' -f1)
echo ${function}$'\t'$name$'\t'$family
done
done >> mini_pangenome.tsv
head mini_pangenome.tsv




