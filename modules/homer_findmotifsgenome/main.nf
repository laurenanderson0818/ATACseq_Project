#!/usr/bin/env nextflow

process FIND_MOTIFS_GENOME {
    label 'process_single'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    tuple val(sample_id), path(peaks_bed)

    output:
    tuple val(sample_id), path("motifs"), emit: motifs

    script:
    """
    findMotifsGenome.pl ${peaks_bed} ${params.genome} motifs -size given
    """

    stub:
    """
    mkdir motifs
    """
}