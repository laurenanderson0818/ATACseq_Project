#!/usr/bin/env nextflow

process BOWTIE2_ALIGN {
    label 'process_high'
    container 'ghcr.io/bf528/bowtie2:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    tuple val(sample_id), path(reads)
    path index
    val name

    output:
    tuple val(sample_id), path('*bam'), emit: bam

    script:
    """
    bowtie2 --very-sensitive -p $task.cpus -x $name -U ${reads} | samtools view -bS - > ${sample_id}.bam
    """

    stub:
    """
    touch ${sample_id}.bam
    """
}