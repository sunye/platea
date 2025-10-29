=begin
Command to Download Css files :
output folder : ../ressource/css

rm -r *
curl --url "https://gitlab.univ-nantes.fr/api/v4/projects/21319/repository/archive.zip?path=src/css" --output output.zip
unzip output.zip
mv antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css/src/css/ .
rm -r antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css/
rm output.zip
=end


system("rm -r ressource/css")
system 'curl --url "https://gitlab.univ-nantes.fr/api/v4/projects/21319/repository/archive.zip?path=src/css" --output ressource/output.zip'
system("unzip ressource/output.zip")
system "mv antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css/src/css/ ressource/"
system "rm ressource/output.zip"
system "rm -r antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css"
system "echo fini"