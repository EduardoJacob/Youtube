
GET_CAPTIONS_FROM_PLAYLIST = function(playlist_id) {
  suppressMessages({
    playlist_videos = tuber::get_playlist_video_ids(playlist_id = playlist_id,max_results = 500)
  })
  # Create empty dataframe to store captions
  # asr stands for Automatic Speech Recognition
  captions = data.frame()
  for (id in playlist_videos) {
    cat(".")
    df = tuber::list_captions(video_id = id)
    captions = rbind(captions,df )
  } 
  cat(" ",length(playlist_videos),"videos,",nrow(captions),"captions") 
  cat("\n")
  
  return(captions)
}
