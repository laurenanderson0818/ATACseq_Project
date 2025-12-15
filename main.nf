// Include your modules here
include {FASTQC} from './modules/fastqc'
include {BOWTIE2_BUILD} from './modules/bowtie2_build'
include {BOWTIE2_ALIGN} from './modules/bowtie2_align'
include {SAMTOOLS_SORT} from './modules/samtools_sort'
include {SAMTOOLS_IDX} from './modules/samtools_idx'
include {TAGDIR} from './modules/homer_maketagdir'
include {MULTIQC} from './modules/multiqc'
include {BAMCOVERAGE} from './modules/deeptools_bamcoverage'
include {FINDPEAKS} from './modules/homer_findpeaks'
include {SAMTOOLS_RM_MT} from './modules/samtools_rm_mt'
include {POS2BED} from './modules/homer_pos2bed'
include {ANNOTATE} from './modules/homer_annotatepeaks'
include {FIND_MOTIFS_GENOME} from './modules/homer_findmotifsgenome'
include {ANNOTATE as ANNOTATE_CDC_PEAKS} from './modules/homer_annotatepeaks'
include {SAMTOOLS_FLAGSTAT} from './modules/samtools_flagstat'


workflow {
    
    Channel.fromPath(params.samplesheet)
    | splitCsv( header: true )
    | map{ row -> tuple(row.name, file(row.path)) }
    | set { read_ch }

    FASTQC(read_ch)

    BOWTIE2_BUILD(params.genome)
    BOWTIE2_ALIGN(read_ch, BOWTIE2_BUILD.out.index, BOWTIE2_BUILD.out.name)

    SAMTOOLS_RM_MT(BOWTIE2_ALIGN.out.bam)
    SAMTOOLS_SORT(SAMTOOLS_RM_MT.out.bam)
    SAMTOOLS_IDX(SAMTOOLS_SORT.out.sorted)

    SAMTOOLS_FLAGSTAT(BOWTIE2_ALIGN.out.bam)

    FASTQC.out.zip.map{ it[1] }.concat(SAMTOOLS_FLAGSTAT.out.flagstat.map{ it[1] }).collect().set{ multiqc_ch }
    
    MULTIQC(multiqc_ch)

    BAMCOVERAGE(SAMTOOLS_IDX.out)

    TAGDIR(SAMTOOLS_SORT.out.sorted)
    TAGDIR.out.tagdir.map { sample_id, tagdir -> tuple(sample_id, tagdir) }.set { peakcalling_ch }
    
    FINDPEAKS(peakcalling_ch)

    POS2BED(FINDPEAKS.out.peaks)

    Channel.fromPath("/projectnb/bf528/students/lander18/final-project-template-laurenanderson0818/significant_peaks.bed")
    | map { bed -> tuple("significant_peaks", bed) }
    | set { diffbind_peaks_ch}

    ANNOTATE(diffbind_peaks_ch)
    FIND_MOTIFS_GENOME(diffbind_peaks_ch)

    Channel.fromPath("/projectnb/bf528/students/lander18/final-project-template-laurenanderson0818/results/cDC1_all_sig_peaks.bed")
        .map { bed -> tuple("cDC1", bed) }
        .set { cdc1_peaks_ch }
    
    Channel.fromPath("/projectnb/bf528/students/lander18/final-project-template-laurenanderson0818/results/cDC2_all_sig_peaks.bed")
        .map { bed -> tuple("cDC2", bed) }
        .set { cdc2_peaks_ch }
    
    cdc1_peaks_ch
        .mix(cdc2_peaks_ch)
        .set { peaks_to_annotate }
    
    ANNOTATE_CDC_PEAKS(peaks_to_annotate)

}