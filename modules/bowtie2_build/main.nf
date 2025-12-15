#!/usr/bin/env nextflow

process BOWTIE2_BUILD {
    label 'process_high'
    container 'ghcr.io/bf528/bowtie2:latest'
    publishDir params.outdir, mode: 'copy'

    input:
    path(genome)

    output:
    path("*.bt2*"), emit: index
    val("${genome.baseName}"), emit: name

    script:
    """
    bowtie2-build --threads $task.cpus ${genome} ${genome.baseName}
    """
    
}