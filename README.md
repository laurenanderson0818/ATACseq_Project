#### Project Description
Developed and implemented a full bioinformatics pipeline for a real-world dataset, focusing on the principles of reproducibility and portability. The publication with this data focused on chromatin accessibility as assayed by ATAC-seq. This project generated an end-to-end pipeline to replicate the experiment and recreated some of their key figures.


#### Introduction
This project analyzes ATAC-seq data from De Sá Fernandes et al. (2024). The study investigates the impact of histone deacetylation on dendritic cells (DCs) by genetically deleting histone deacetylase 1 (HDAC1). The authors performed ATAC-seq on sorted splenic conventional dendritic cells (cDC1 and cDC2) from wild-type (WT) and HDAC1-deleted (KO) mice following poly(I:C) treatment. The data (available through GEO accession GSE266584), includes 8 ATAC-seq samples comparing WT and KO conditions across two dendritic cell types. The paper found that HDAC1 deletion impacts cDC2 development negatively while leaving cDC1 differentiation the same. They identified key transcription factors whose chromatin accessibility and expression are regulated by HDAC1. This analysis attempts to reproduce the ATAC-seq analysis and generate quality control metrics and visualizations to understand HDAC1's role in dendritic cell development.

Citation: Cristiano De Sá Fernandes, Philipp Novoszel, Tommaso Gastaldi, Dana Krauß, Magdalena Lang, Ramona Rica, Ana P. Kutschat, Martin Holcmann, Wilfried Ellmeier, Davide Seruggia, Herbert Strobl, Maria Sibilia (2024). The histone deacetylase HDAC1 controls dendritic cell development and anti-tumor immunity, _Cell Reports, 43(6)_, 114308, https://doi.org/10.1016/j.celrep.2024.114308.


#### Deliverables
1. main.nf (Nextflow workflow)
2. README.md (Introduction)
3. ATAC-seq_Report.ipynb (Methods, Discussion, Figure Reproduction, and ATAC-seq QC metrics)
4. diff_bind.Rmd (DiffBind Analysis completed in R)
