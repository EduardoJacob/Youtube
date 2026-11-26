
DOWNLOAD_CAPTIONS_WITH_TUBER = function(videos) {
  download_folder = file.path("youtube_captions",videos$playlist_title[1])
  
  # Download each caption
  for ( i in 1:nrow(videos) ) {
    
    file_name = videos$video_title[i]
    file_path = file.path(download_folder,paste0(file_name,".",videos$language[i],".srt"))
    
    if ( file.exists(file_path) ) {
      cat("Caption already exists:", file_path, "\n") 
      next
    } 
    
    cat("\nDownloading caption with tuber:", file_path, "\n")
    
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
    
    if ( !is.null(captions) ) writeLines(captions, file_path)
    
   
  } 
  
}
