
#!/usr/bin/env bash 

base="/home/ndono_school/Downloads/bioinformatics/pangenomes"
results="${base}/results"

cd ${base}

# Downloading stap reads
mkdir -p ${base}/data/genome

cat ${base}/scripts/stap_Ag.txt | awk '{print $3}' | while read line; do 
	echo " Downloading '${line}' "
	conda run -n ncbi_dataset datasets download genome taxon "Streptococcus agalactiae" \
	--assembly-level complete \
	--search "${line}" \
	
	# Rename the downloaded file
    	mv ncbi_dataset.zip ${base}/data/genome/${line}.zip
done
# unzip and get respective directiries
for f in *.zip; do
    dir="${f%.zip}"
    mkdir -p "$dir"
    unzip "$f" -d "$dir"
done


# from each we get only one fna 
cd ${base}/data/genome
mkdir -p fnas

for i in */; do
	i=${i%/}
	fna=$(find "${i}" -type f \( -name "GCF_*.fna" -o -name "GCA_*.fna" \) | head -n 1)
	
	if [ -n "${fna}" ]; then
		mkdir fnas/agalactiae_${i}
		cp "${fna}" "fnas/agalactiae_${i}/${i}.fna"
		echo "Coping ${i}"
	else 
		echo "No req for ${i}"
	fi
done


#gene annotation
cd ${base}/data/genome/fnas
mkdir -p ${base}/results/annotated

for dir in agalactiae_*/; do
	echo " Processing '${dir}'"
	basen=$(basename ${dir} | sed 's/agalactiae_//')
	fna=$(find "${dir}" -type f -name "*.fna" | head -n 1)
	
	if [ -n  "${fna}" ] && [ -f "${fna}" ]; then
		 conda run -n prokka_env prokka "$fna" \
           	 --kingdom Bacteria \
            	--genus Streptococcus \
            	--species agalactiae \
            	--strain "$basen" \
            	--usegenus \
            	--addgenes \
            	--prefix "Streptococcus_agalactiae_${basen}" \
            	--outdir "${base}/results/annotated/${basen}_prokka"

       	 echo "Annotated ${basen}"
    	else
        	echo "No .fna found in ${dir}"
    	fi
done

#Curating Prokka output files
#Find the strain code from the DEFINITION line, join the ORGANISM field onto one line, then replace 'Unclassified' with the actual strain name.
cd ${base}/results/annotated

for dir in *_prokka/; do	
	echo "Processing '${dir}'"
	gbk_f=$(find "${dir}" -type f -name "*.gbk" | head -n 1)
	basen=$(basename "${dir}" _prokka)
	if [ -n "${gbk_f}" ] && [ -f "${gbk_f}" ];then
		strain=$(grep -m 1 'DEFINITION' "${gbk_f}" )
		echo " Found '${strain}'"
		sed -i '/ORGANISM/{N;s/\n/ /}' "${gbk_f}"
		sed -i "s/[[:space:]]*unclassified.*/ ${basen}/g" "${gbk_f}"
		echo "Cleaned '${gbk_f}'"
	else
		echo " GBK_F: '${gbk_f}'  not found "
	fi
done

#Finding gene families
#manual curation of few faa 
# adding strain name to faa
cd ${base}/results/annotated

for dir in *_prokka/;do
	echo 'Curating "${dir}"'
	faa_f=$(find "${dir}" -type f -name '*.faa'| head -n 1)
	basen=$(basename "${dir}" | sed 's/_prokka//')
	if [ -n "${faa_f}" ] && [ -f "${faa_f}" ]; then
		
		sed -i "s/^>/>${basen}|/" "${faa_f}"
		echo "'${faa_f}' curated"
	else
		echo "'${faa_f}' is missing"
	fi
		
done 
echo ' Faa files curated '


#####################################
#mini database creation using blast

# adding strain name to gbk
cd ${base}/data/genome/fnas/annotated_mini

for faa_f in *.faa;do
	echo "Processing '${faa_f}'"
	basen=$(basename "${faa_f}" | awk -F'_' '{print $3}' )
	if [ -n "${faa_f}" ] && [ -f "${faa_f}" ]; then
		
		sed -i "s/^>/>${basen}|/" "${faa_f}"
		echo "'${faa_f}' curated"
	else
		echo "'${faa_f}' is missing"
	fi
		
done 
echo ' Faa files curated '

# creating database
#############################

#move all faa file into one faa file
cd ${base}/data/genome/fnas/annotated_mini



cat *.faa > mini_genome.faa
mv mini_genome.faa ${base}/results/annotated/blast/mini

cd ${base}/results/annotated/blast/mini
mkdir -p ${base}/results/annotated/blast/mini/database/mini_genomes

#make database
conda run -n blast_env makeblastdb -in mini_genome.faa -dbtype prot -out database/mini_genomes 

#doing blastp searchs all gene against each other giving evalue of similarity
conda run -n blast_env blastp -query mini_genome.faa -db database/mini_genomes -outfmt "6 qseqid sseqid evalue" > database/mini_genomes/mini-genomes.blast	
	
	
# After creating your family pangenome for functional analysis 
# functional annotation
#cd ${base}/results

#cat mini_genome.faa | grep '>' | cut -d' ' -f2- | sort | uniq | while read function
#do 
#grep ${function} mini_genome.faa | cut -d'>' -f2 | while read name
#do 
#family=$(grep "${name}" 'pangenome_families (1).csv' | cut -d',' -f1)
#echo ${function}$'\t'$name$'\t'$family
#done
#done >> mini_pangenome.tsv
#head mini_pangenome.tsv	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	 
	
		

