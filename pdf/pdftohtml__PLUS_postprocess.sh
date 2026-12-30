:

for i
do :

   i_bn=$(basename "${i}" .pdf)

   # derived from the command being used within Emacs dired:
   #
   #	~/bin/pdftohtml -xml -i -nomerge -hidden -stdout * | ~/bin/pdftohtml__postprocess.pl > $(basename * .pdf).pdftohtml.xml

cat <<EOF
***	~/bin/pdftohtml -xml -i -nomerge -hidden -stdout "${i}" | ~/bin/pdftohtml__postprocess.pl > "${i_bn}.pdftohtml.xml"
EOF

   ~/bin/pdftohtml -xml -i -nomerge -hidden -stdout "${i}" | ~/bin/pdftohtml__postprocess.pl > "${i_bn}.pdftohtml.xml"

done
