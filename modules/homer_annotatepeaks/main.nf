#!/usr/bin/env nextflow

process ANNOTATE {
    label 'process_single'
    container 'ghcr.io/bf528/homer_samtools:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    tuple val(sample_id), path(peaks_bed)

    output:
    tuple val(sample_id), path("${sample_id}annotated_peaks.txt"), emit: annotated

    script:
    """
    annotatePeaks.pl ${peaks_bed} ${params.genome} -gtf ${params.gtf} > ${sample_id}annotated_peaks.txt
    """

    stub:
    """
    touch annotated_peaks.txt
    """
}