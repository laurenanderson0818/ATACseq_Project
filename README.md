#### Introduction (description of the source data and publication)

Publication: Cristiano De Sá Fernandes, Philipp Novoszel, Tommaso Gastaldi, Dana Krauß, Magdalena Lang, Ramona Rica, Ana P. Kutschat, Martin Holcmann, Wilfried Ellmeier, Davide Seruggia, Herbert Strobl, Maria Sibilia (2024). The histone deacetylase HDAC1 controls dendritic cell development and anti-tumor immunity, _Cell Reports, 43(6)_, 114308, https://doi.org/10.1016/j.celrep.2024.114308.

This project analyzes ATAC-seq data from De Sá Fernandes et al. (2024). The study investigates the impact of histone deacetylation on dendritic cells (DCs) by genetically deleting histone deacetylase 1 (HDAC1). The authors performed ATAC-seq on sorted splenic conventional dendritic cells (cDC1 and cDC2) from wild-type (WT) and HDAC1-deleted (KO) mice following poly(I:C) treatment. The data (available through GEO accession GSE266584), includes 8 ATAC-seq samples comparing WT and KO conditions across two dendritic cell types. The paper found that HDAC1 deletion impacts cDC2 development negatively while leaving cDC1 differentiation the same. They identified key transcription factors whose chromatin accessibility and expression are regulated by HDAC1. This analysis attempts to reproduce the ATAC-seq analysis and generate quality control metrics and visualization to understand HDAC1's role in dendritic cell development.


#### Methods (how to run this pipeline)
To run this ATAC-seq pipeline, the ATAC-seq data must first be downloaded from the NCBI GEO database using the SRA toolkit in the terminal. The GEO Accession number for this data is GSE266584, and when using the SRA toolkit commands will dowload the correct files to the working directory and allow for downstream analysis. These files must be organized in a spreadsheet that contains the name of the sample and a path to the data which can be fed into the pipeline using Channel.fromFilePairs.

To begin using the pipeline, run the command 'nextflow run main.nf -profile singularity,cluster' which will perform quality control with FastQC. Then, the reads will be aligned to the reference genome using Bowtie2 before mitochondrial reads are removed. Samtools will sort and index the BAM files, and bigWigs will be generated. Then, HOMER will call peaks in this data and a MultiQC report will also be generated. This first half of the pipeline will produce individual peak files for each sample in the results directory.

After running the pipeline to this point, the next steps will occur in R. Using R, run the DiffBind analysis script that identifies differentially accessible regions (DARs) between WT and KO conditions in each cell type (cDC1 and cDC2). This analysis will generate CSV files will all peaks and fold changes for each gene in these samples as well as BED files of significant gain and loss peaks.

After completing the analysis on R, the rest of the pipeline can be run on the resulting data. The cDC-specific peaks will be annotated using HOMER. Finally, the annotations are used with the downloaded RNA-seq data to create correlation plots, calculate QC metrics, and generate heatmaps to visualize ATAC-seq results.

#### Deliverables

1. main.nf (Nextflow workflow)
2. README.md (Introduction and Methods)
3. ATAC-seq_Report.ipynb (Figure 6 Reproduction & ATAC-seq QC metrics & Discussions/Report)
4. diff_bind.Rmd (DiffBind Analysis)
