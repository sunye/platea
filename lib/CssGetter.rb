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

def get_git_folder(dest_folder,id_project,path = "",gitlab_link)
  system("powershell.exe","rm -r #{dest_folder}")
  system("powershell.exe","mkdir #{dest_folder}")
  system 'curl --url "https://'+gitlab_link+'/api/v4/projects/'+id_project+'/repository/archive.zip?path='+path+'" --output '+dest_folder+'/output.zip'
  system("powershell.exe","Expand-Archive -Path '#{dest_folder}/output.zip' -DestinationPath '#{dest_folder}'")
  system("powershell.exe","rm #{dest_folder}/output.zip")
  system("powershell.exe","mv #{dest_folder}/*  #{dest_folder}/toRemove")
  system("powershell.exe","mv #{dest_folder}/toRemove/#{path}/* #{dest_folder}")
  system("powershell.exe","rm -r #{dest_folder}/toRemove")

end

#system("rm -r ressource/css")
# system 'curl --url "https://gitlab.univ-nantes.fr/api/v4/projects/21319/repository/archive.zip?path=src/css" --output ressource/output.zip'
# system("unzip ressource/output.zip")
# system "mv antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css/src/css/ ressource/"
# system "rm ressource/output.zip"
# system "rm -r antora-custom-nu-theme-master-5d180c9d976cf96030d8cad97e9d2bd2aba085f4-src-css"
# system "echo fini"

get_git_folder("ressource/css","21319","src/css","gitlab.univ-nantes.fr")
#system("unzip ressource/css/output.zip")