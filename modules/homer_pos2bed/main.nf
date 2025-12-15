#!/usr/bin/env nextflow

process POS2BED {
   label 'process_single'
   container 'ghcr.io/bf528/homer_samtools:latest'
   publishDir params.outdir, mode: 'copy'

   input:
   tuple val(sample_id), path(homer_txt)

   output:
   tuple val(sample_id), path("${sample_id}.bed"), emit: peaks_bed

   script:
   """
   pos2bed.pl ${homer_txt} | grep -v '^#' > ${sample_id}.bed
   """

}