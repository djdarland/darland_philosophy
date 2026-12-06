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
$EDITOR page_out01.tex
pdflatex page_out01.tex
# $EDITOR $1.tex
# $EDITOR djd2
# evince $1.pdf
evince page_out01.pdf
