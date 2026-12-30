

RENAME_VIDEO_TITLES = function(videos,playlist,old_str,new_str) {
  # RENAME_VIDEO_TITLES(videos,playlist="📜 NotebookLM",old_str="NotebookLM",new_str="Gemini Notebook")
  renames = 0
  
  for ( i in 1:nrow(videos) ) {

    if ( is.na(videos$playlist_title[i] ) ) next
    if ( videos$playlist_title[i] != playlist ) next
   
    old_title = videos$video_title[i]
    new_title = gsub(old_str, new_str, old_title, fixed = TRUE)
    
    if ( old_title == new_title ) {
      message("No change for video title: ", old_title)
      next
    }
    
    message("Updating video title: ", old_title," to ", new_title)
    tuber::update_video_metadata(video_id = videos$video_id[i], title = new_title) 
    renames = renames + 1
  } # for
  
  if ( renames == 0 ) {
    message("No video titles were updated.")
  } else {
    message("Total video titles updated: ", renames)
  }
  
}
 
 
