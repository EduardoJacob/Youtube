
DOWNLOAD_CAPTIONS_WITH_TUBER = function(videos) {
  captions_already_exists = 0
  captions_downloaded = 0
  captions_download_error = 0
  videos_without_captions = 0
  
  download_folder = file.path("youtube_captions",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    # i = 9
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".",videos$language[i],".srt"))
    
    cat("\n",i," - Downloading caption with TUBER: ", file_name, "\n",sep="")
    
    if ( file.exists(file_path) ) {
      cat("Caption already exists.\n") 
      captions_already_exists = captions_already_exists + 1
      next
    } 
    
    if ( is.na(videos$caption_id[i] ) ) {
      cat("No caption available.\n")
      videos_without_captions = videos_without_captions + 1
      next
    }
    
    captions = tryCatch(
      
      tuber::download_caption(
        caption_id = videos$caption_id[i],
        lang = videos$language[i],
        format = "sbv",
        as_raw = FALSE
      ),
      
      error = function(e) {
        message("Error downloading caption: ", conditionMessage(e))
      }
    )
    
    if ( is.character(captions) ) { 
      captions_downloaded = captions_downloaded + 1
      writeLines(captions, file_path)
    } else {
      captions_download_error = captions_download_error + 1
    }
   
  } 
  
  cat("\nTotal captions already exist :", captions_already_exists, "\n")
  cat("Total captions downloaded    :", captions_downloaded, "\n")
  cat("Total Videos without captions:", videos_without_captions, "\n")
  cat("Total captions download Error:", captions_download_error, "\n")
}
