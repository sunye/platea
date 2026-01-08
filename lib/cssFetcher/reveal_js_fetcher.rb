# frozen_string_literal: true
require_relative '../tasks/task'
require 'tmpdir'
require 'git'
require 'uri'
require 'pathname'


class RevealJsFetcher
  include Task
  def get_reveals_js(ressource_target, version = '4.5.0')
    folder_into_revealjs = ["dist","plugin"]
    other_folder = ["css","js"]
    cach_dir = "build/.cache/"
    reveal_js_dir = ressource_target + "/reveal.js"
      git_url = "https://github.com/hakimel/reveal.js.git"

    puts("try to clone #{git_url} version #{version}")
    g = Git.clone(URI(git_url),Pathname('reveal.js'),:path => Pathname(cach_dir), branch: version,:depth => 1)

    puts("copy of folder in #{ressource_target}/reveal.js")
    FileUtils.mkdir_p(ressource_target+"/reveal.js")

    folder_into_revealjs.each { |folder|
      FileUtils.mkdir_p(ressource_target+"/reveal.js/#{folder}")
      puts("copy of "+folder+" ...")
      source_dir = File.join(cach_dir + "/reveal.js", folder)
      dest_dir = File.join(ressource_target,"reveal.js/#{folder}")
      FileUtils.cp_r(Dir.glob("#{source_dir}/."), dest_dir)

    }

    other_folder.each { |folder|
      FileUtils.mkdir_p(ressource_target+"/#{folder}")
      puts("copy of "+folder+" ...")
      source_dir = File.join(cach_dir + "/reveal.js", folder)
      dest_dir = File.join(ressource_target,"#{folder}")
      FileUtils.cp_r(Dir.glob("#{source_dir}/."), dest_dir)

    }


  rescue Git::FailedError
    puts("the repo si already exists.")
    puts("downloading update...")
    FileUtils.cd(cach_dir) do
        g = Git.open(Pathname('reveal.js'))
        g.pull
    end

    puts("copy of folder in #{ressource_target}/reveal.js")

    folder_into_revealjs.each { |folder|
      FileUtils.mkdir_p(ressource_target+"/reveal.js/#{folder}")
      puts("copy of "+folder+" ...")
      source_dir = File.join(cach_dir + "/reveal.js", folder)
      dest_dir = File.join(ressource_target,"reveal.js/#{folder}")
      FileUtils.cp_r(Dir.glob("#{source_dir}/."), dest_dir)

    }
    other_folder.each { |folder|
      FileUtils.mkdir_p(ressource_target+"/#{folder}")
      puts("copy of "+folder+" ...")
      source_dir = File.join(cach_dir + "/reveal.js", folder)
      dest_dir = File.join(ressource_target,"#{folder}")
      FileUtils.cp_r(Dir.glob("#{source_dir}/."), dest_dir)

    }

  end


  # @param args : les argument de la tache éxécutée
  # pour récupérer le reveals js il y a trois mode
  # avec  args == 1 : seul le dossier de destination à été présenté donc cela va télécharger revealjs 4.5.0 dans une cache et récupéré les dossier plugin et dist
  # avec args == 2 : on peut spécifier la version dans le second argument
  # avec args == 3 : on peut spécifier les dossier voulu dans reveals js ( a la place de just plugin et dist)
  def execute(args = [])
    if args.length == 0
      puts("require min dest_Folder")
      return -1

    else if args.length == 1
           puts("reveals js download...")
           get_reveals_js(args[0])

         else if args.length == 2
                puts("reveals js download with verison specified...")
                get_reveals_js(args[0],args[1])
              else if args.length == 3
                     puts("reveals js download with verison specified and folder selected...")
                       get_reveals_js(args[0],args[1], args[2])
                     end
              end

         end
    end
  end
end


reveal = RevealJsFetcher.new
reveal.execute(["build/site"])
# reveal.execute(["ressource","4.5.0"])
