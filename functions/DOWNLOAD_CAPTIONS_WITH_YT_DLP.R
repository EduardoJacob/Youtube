
DOWNLOAD_CAPTIONS_WITH_YT_DLP = function(videos) {
  captions_already_exists = 0
  captions_downloaded = 0
  # captions_download_error = 0
  videos_without_captions = 0
  
  download_folder = file.path("youtube_captions",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    # i = 10
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".",videos$language[i],".srt"))
    
    cat("\n",i," - Downloading caption with YT-DLP: ", file_name, "\n",sep="")
    
    if ( file.exists(file_path) ) {
      cat("Caption already exists.\n") 
      captions_already_exists = captions_already_exists + 1
      next
    } 
  
    if ( is.na(videos$caption_id[i]) ) {
      cat("No caption available.\n")
      videos_without_captions = videos_without_captions + 1
      next
    }
    
    cat("Check the output on the terminal.\n")
     
    command = "./tools/yt-dlp.exe --skip-download --write-subs --write-auto-subs --sub-format srt "
    command = paste0(command,"--extractor-args 'youtube:skip=translated_subs' ")
    command = paste0(command,"--sub-langs '",videos$language[i],"' ")
    command = paste0(command,"-P '",download_folder,"' ")
    
    # command = paste0(command,"-o '",file_name,"' ")
    forced_file_name = paste0("subtitle:",file_name)
    command = paste0(command,"-o '",forced_file_name,"' ")
    
    command = paste0(command,"'",videos$video_url[i],"'")
    
    rstudiotools::terminal(command = command,caption = "Captions")
    captions_downloaded = captions_downloaded + 1
    
  } 
  
  cat("\nTotal captions already exist :", captions_already_exists, "\n")
  cat("Total captions downloaded      :", captions_downloaded, " (some may have failed...)\n")
  cat("Total Videos without captions  :", videos_without_captions, "\n")
  # cat("Total captions download Error:", captions_download_error, "\n")
  
}
