
DOWNLOAD_VIDEOS_WITH_YT_DLP = function(videos) {
  download_folder = file.path("youtube_videos",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".mp4"))
    
    if ( file.exists(file_path) ) {
      cat("Video already exists:", file_path, "\n") 
      next
    } 
  
    cat("\nDownloading video with yt_dlp:", file_path, "\n")
    
    # ./tools/yt-dlp.exe --list-subs 'https://www.youtube.com/watch?v=Oht-pdPw8eo'
    
    command = "./tools/yt-dlp.exe "
    command = paste0(command, "-f 'bv*+ba/b' ")
    command = paste0(command, "--merge-output-format mp4 ")
    command = paste0(command, "-P '", download_folder, "' ")
    command = paste0(command, "-o '", file_name, "' ")
    command = paste0(command, "'", videos$video_url[i], "'")
    
    rstudiotools::terminal(command = command,caption = "Videos")
    
  } 
  
}
