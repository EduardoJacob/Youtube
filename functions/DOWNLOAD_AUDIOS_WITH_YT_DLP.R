
DOWNLOAD_AUDIOS_WITH_YT_DLP = function(videos) {
  audios_already_exists = 0
  audios_downloaded = 0
  
  download_folder = file.path("youtube_audios",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".mp3"))
    
    cat("\n",i," - Downloading audio with YT-DLP: ", file_name, "\n",sep="")
    
    if ( file.exists(file_path) ) {
      cat("Audio already exists:", file_path, "\n") 
      audios_already_exists = audios_already_exists + 1
      next
    } 
  
    command = "./tools/yt-dlp.exe --extract-audio "
    command = paste0(command,"--audio-format mp3 --audio-quality 0 ")
    command = paste0(command,"-P '",download_folder,"' ")
    command = paste0(command,"-o '",file_name,"' ")
    command = paste0(command,"'",videos$video_url[i],"'")
    
    rstudiotools::terminal(command = command,caption = "Audios")
    audios_downloaded = audios_downloaded + 1
  } 
  
  cat("\nTotal audios already exist :", audios_already_exists, "\n")
  cat("Total audios downloaded    :", audios_downloaded, " (some may have failed...)\n")
  
}
