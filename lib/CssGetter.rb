require 'tmpdir'
require 'os'
require 'httparty'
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
#
# #TODO : le faire directement en ruby car il y a des outil de pas installer
# # site qui traduit outil curl en ruby, s'adapter en ruby
# # dossier temporaire ?
# def get_git_folder(dest_folder,id_project,path = "",gitlab_link)
#   system("rm -r #{dest_folder}")
#   system("mkdir #{dest_folder}")
#   system 'curl --url "https://'+gitlab_link+'/api/v4/projects/'+id_project+'/repository/archive.zip?path='+path+'" --output '+dest_folder+'/output.zip'
#   system("unzip #{dest_folder}/output.zip -d #{dest_folder}")
#   system("rm #{dest_folder}/output.zip")
#   system("mv #{dest_folder}/*  #{dest_folder}/toRemove")
#   system("mv #{dest_folder}/toRemove/#{path}/* #{dest_folder}")
#   system("rm -r #{dest_folder}/toRemove")
# end


#fonction qui vas chercher un dossier dans un repot git et permet de le télécharger et l'envoyer à l'emplacement voulu
def get_git_folder(dest_folder,id_project,path = "",gitlab_link)
  FileUtils.mkdir_p(dest_folder)
  Dir.mktmpdir(nil,) do |dir|

    url = "https://#{gitlab_link}/api/v4/projects/#{id_project}/repository/archive.zip?path=#{path}"
    res = HTTParty.get(url)
    File.write("#{dir}/output.zip", res.body)
    #system 'curl --url "https://'+gitlab_link+'/api/v4/projects/'+id_project+'/repository/archive.zip?path='+path+'" --output '+dir+'/output.zip'
    if OS.windows?
      system("Expand-Archive -Force  #{dir}/output.zip #{dir}")
    else if OS.linux? or OS.mac?
           system("unzip #{dir}/output.zip -d #{dir}")
         end
    end

    FileUtils.remove_file("#{dir}/output.zip", force=true)
    doss = Dir.glob("#{dir}/**/*")
    name_folder = doss.first
    FileUtils.mv(name_folder,File.join(File.dirname(name_folder),"toRemove"))
    FileUtils.mv("#{dir}/toRemove/#{path}", dest_folder,force: true)
  end

end

#get_git_folder("ressource/css","21319","src/css","gitlab.univ-nantes.fr")
#get_git_folder2("ressource/css","21319","src/css","gitlab.univ-nantes.fr")
#system("unzip ressource/css/output.zip")
get_git_folder("ressource","21319","src/css","gitlab.univ-nantes.fr")
