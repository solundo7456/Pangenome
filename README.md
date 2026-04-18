# Pangenome Analysis of *Streptococcus agalactiae*

A pangenome represents the complete set of genes found across all strains of a species. It is typically divided into the **core genome** (genes shared by all strains) and the **accessory genome** (genes present in some but not all strains, including unique genes). Pangenome analysis is an important approach in comparative genomics for understanding species diversity, adaptation, evolution, virulence, and antimicrobial resistance.

This repository contains a practical pangenomics workflow for *Streptococcus agalactiae*, developed by following the general workflow presented in the **Carpentries Incubator – Pangenome Analysis in Prokaryotes** workshop materials.

## Project Workflow

The main pipeline is implemented in `script.sh` and follows these key steps:

1. **Genome Downloading**  
   Public genomes of *Streptococcus agalactiae* were downloaded from :contentReference[oaicite:0]{index=0} using the `datasets` command-line tool.

2. **Genome Annotation**  
   Genomes were structurally and functionally annotated using :contentReference[oaicite:1]{index=1} to predict genes and generate protein FASTA files (`.faa`).

3. **Protein Sequence Preparation**  
   Protein files from selected genomes were combined to generate `mini-genomes.faa`, a reduced dataset used for manual pangenome construction and similarity analysis.

4. **BLAST Database Construction**  
   A local protein database was created using `makeblastdb`.

5. **Sequence Similarity Search**  
   All-vs-all protein comparisons were performed using :contentReference[oaicite:2]{index=2}.

6. **Pangenome Construction in Jupyter Notebook**  
   BLAST results were analyzed in Python/Jupyter Notebook to:
   - identify reciprocal best hits (RBH)
   - infer gene families
   - separate core and accessory genes
   - construct pangenome tables

7. **Outputs Generated**
   - `pangenome_family.csv` – gene family presence/absence table  
   - `mini_pangenome.tsv` – pangenome with functional annotation  
   - additional intermediate BLAST and annotation files

## Repository Purpose

This project was created for learning and practical application of comparative genomics and pangenomics methods, while gaining experience with Linux, Bash scripting, Python, BLAST, genome annotation, and biological data analysis.

## Acknowledgment

This workflow was inspired by and broadly follows the training structure of:

**The Carpentries Incubator – Pangenome Analysis in Prokaryotes**

  
> It is part of The Carpentries Incubator
> https://carpentries-incubator.github.io/pangenomics/02-downloading-genomes/index.html
