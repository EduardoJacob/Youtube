
DOWNLOAD_CAPTIONS_WITH_YT_DLP = function(videos) {
  download_folder = file.path("youtube_captions",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".",videos$language[i],".srt"))
    
    if ( file.exists(file_path) ) {
      cat("Caption already exists:", file_path, "\n") 
      next
    } 
  
    cat("\nDownloading caption with yt_dlp:", file_path, "\n")
    
    # ./tools/yt-dlp.exe --list-subs 'https://www.youtube.com/watch?v=Oht-pdPw8eo'
    
    command = "./tools/yt-dlp.exe --skip-download --write-subs --write-auto-subs --sub-format srt "
    #command = "./tools/yt-dlp.exe --skip-download --write-subs --sub-format srt "
    command = paste0(command,"--extractor-args 'youtube:skip=translated_subs' ")
    #command = paste0(command,"--sub-langs '",videos$language[i],".*' ")
    command = paste0(command,"--sub-langs '",videos$language[i],"' ")
    command = paste0(command,"-P '",download_folder,"' ")
    command = paste0(command,"-o '",file_name,"' ")
    command = paste0(command,"'",videos$video_url[i],"'")
    
    rstudiotools::terminal(command = command,caption = "Captions")
    
  } 
  
}
