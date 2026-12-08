# 05) ./t4_new_proofs;;
# 06) ./PM01.sh pmdemo_proofs_p.djd.tex;;
#./d2p_new_proofs.sh pmdemo_proofs
unicon dot_to_paren_new_proofs 2>djd22
if [ $? -eq 0 ]; then
    echo "Compile worked"
else
    echo "Compile error"
    $EDITOR djd22
    exit
fi
rm pmdemo_proofs_p.djd.tex
./dot_to_paren_new_proofs <pmdemo_proofs.tex >pmdemo_proofs_p.djd.tex 2>djd2
if [ $? -eq 0 ]; then
    echo "Dot to paren worked"
else
    echo "Dot to paren error"
    $EDITOR dbg2.txt
    $EDITOR djd2
    $EDITOR dbg.txt
    exit
fi
# $EDITOR $1_p.djd.tex
pdflatex pmdemo_proofs.tex
pdflatex pmdemo_proofs_p.djd.tex
# $EDITOR $1.tex
# $EDITOR djd2
# evince $1.pdf
# evince $1_p.djd.pdf
#snobol4 -p -g -l PM_out01.txt PM01.sno
rm data_out01.txt
rm page_out01.tex
rm page_out01.pdf
rm text_out01.txt
rm summary_out01.txt
rm process_out01.txt
rm debug_out01.txt
# snobol4 -l PM_out01.txt PM01.sno
snobol4 -p -g -l PM_out01.txt PM01.sno

# $EDITOR $1_p.djd.tex
# $EDITOR page_out01.tex
pdflatex page_out01.tex
# $EDITOR $1.tex
# $EDITOR djd2
# evince $1.pdf
evince page_out01.pdf
