

DOWNLOAD_AUDIOS_WITH_FFMPEG = function(videos) {
  playlist_title = videos$playlist_title[1]
  
  folder_videos = file.path("youtube_videos",playlist_title)
  folder_audios = file.path("youtube_audios",playlist_title)
 
  # Download each audio
  for ( i in 1:nrow(videos) ) {
    file_name = videos$video_title[i]
    
    path_videos = file.path(folder_videos,paste0(file_name,".mp4"))
    path_audios = file.path(folder_audios,paste0(file_name,".mp3"))
    
    if ( file.exists(path_audios) ) {
      cat("Audio already exists:", path_audios, "\n") 
      next
    }
    
    if ( !file.exists(path_videos) ) {
      cat("Cannot extract audio due to video not found:", path_videos, "\n") 
      next
    }
    
    cat("Extracting audio:", path_audios, "\n")
    
    command = "./tools/ffmpeg.exe -i "
    command = paste0(command,"'",path_videos,"'")
    command = paste0(command," -vn -c:a aac -b:a 192k ")
    command = paste0(command,"'",path_audios,"'")
    
    rstudiotools::terminal(command = command,caption = "ffmpeg")
    
  }
}

