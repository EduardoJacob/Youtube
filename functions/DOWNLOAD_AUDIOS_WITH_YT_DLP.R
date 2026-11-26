
DOWNLOAD_AUDIOS_WITH_YT_DLP = function(videos) {
  download_folder = file.path("youtube_audios",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".mp3"))
    
    if ( file.exists(file_path) ) {
      cat("Audio already exists:", file_path, "\n") 
      next
    } 
  
    cat("\nDownloading audio with yt_dlp:", file_path, "\n")
    
    command = "./tools/yt-dlp.exe --extract-audio "
    command = paste0(command,"--audio-format mp3 --audio-quality 0 ")
    command = paste0(command,"-P '",download_folder,"' ")
    command = paste0(command,"-o '",file_name,"' ")
    command = paste0(command,"'",videos$video_url[i],"'")
    
    rstudiotools::terminal(command = command,caption = "Audios")
    
  } 
  
}
