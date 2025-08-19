#!/bin/bash


WORKDIR=/workspace/result/
THDIR=/workspace/result/tophat/tophat/
ANNOT=/workspace/data/athal_genes.gtf 

cuffmerge -g $ANNOT -p 8 -o $WORKDIR/Cuffmerge /workspace/commands/GTFs.txt


# calling cuffdiff and used the the merged.gtf file as the reference from the previous command 
cuffdiff -o $WORKDIR/Cuffdiff -p 10 $WORKDIR/Cuffmerge/merged.gtf \
          $THDIR/Day8/accepted_hits.bam \
          $THDIR/Day16/accepted_hits.bam