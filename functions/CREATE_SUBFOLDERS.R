
CREATE_SUBFOLDERS = function(playlist_title) {
  # Create subfolders for thumbnails and captions
  subfolders = c("youtube_thumbnails", 
                 "youtube_captions", 
                 "youtube_summaries", 
                 "youtube_tags",
                 "youtube_videos",
                 "youtube_audios",
                 "youtube_summaries_html")
  
  for (subfolder in subfolders) {
    subfolder = file.path(subfolder,playlist_title)
    
    if ( dir.exists(subfolder) ) {
      cat("Subfolder already exists:", subfolder, "\n")
    } else {
      cat("Creating subfolder:", subfolder, "\n")
      dir.create(subfolder, recursive = TRUE)
      
    }
  }
   
}
