require_relative '../tasks/task'
require 'tmpdir'
require 'os'
require 'httparty'

class Cssfetcher
  include Task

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

  def execute(args = [])
    if args.length == 0
      puts("require dest_Folder, gitlab id_project, the path of directory you want in the gitlab repo, and the gitlab_link(gitlab.univ-nantes.fr or gitlab.com ...")
      return -1
    end
    # exemple : get_git_folder("ressource","21319","src/css","gitlab.univ-nantes.fr")
    get_git_folder(args[0],args[1],args[2],args[3])
  end
end

# css = Cssfetcher.new
# css.execute(["build/","21319","src/css","gitlab.univ-nantes.fr"])