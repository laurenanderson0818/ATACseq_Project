#!/usr/bin/env nextflow

process SAMTOOLS_RM_MT {
    label 'process_single'
    container 'ghcr.io/bf528/samtools:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    tuple val(sample_id), path(bam)

    output:
    tuple val (sample_id), path("${sample_id}.noMT.bam"), emit: bam

    script:
    """
    samtools view -b -h -e 'rname!="chrM"' $bam > ${sample_id}.noMT.bam
    """

}