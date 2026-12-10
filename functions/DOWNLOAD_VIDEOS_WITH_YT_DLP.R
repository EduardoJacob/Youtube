
DOWNLOAD_VIDEOS_WITH_YT_DLP = function(videos) {
  videos_already_exists = 0
  videos_downloaded = 0
 
  download_folder = file.path("youtube_videos",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".mp4"))
    
    cat("\n",i," - Downloading video with YT-DLP: ", file_name, "\n",sep="")
    
    if ( file.exists(file_path) ) {
      cat("Video already exists.\n") 
      videos_already_exists = videos_already_exists + 1
      next
    } 
  
    command = "./tools/yt-dlp.exe "
    command = paste0(command, "-f 'bv*+ba/b' ")
    command = paste0(command, "--merge-output-format mp4 ")
    command = paste0(command, "-P '", download_folder, "' ")
    command = paste0(command, "-o '", file_name, "' ")
    command = paste0(command, "'", videos$video_url[i], "'")
    
    rstudiotools::terminal(command = command,caption = "Videos")
    videos_downloaded = videos_downloaded + 1
  } 
  
  cat("\nTotal videos already exist :", videos_already_exists, "\n")
  cat("Total videos downloaded    :", videos_downloaded, " (some may have failed...)\n")
   
}
