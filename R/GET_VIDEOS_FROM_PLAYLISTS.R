
GET_VIDEOS_FROM_PLAYLISTS = function(playlists) {
  # playlists = data.frame(playlist_id=playlist, playlist_title=playlist_title)
  channel_title = vector()
  # channel_handle = vector() Not available here
  channel_id = vector()
  
  playlist_title = vector()
  playlist_id = vector()
  
  video_title = vector()
  video_id = vector()
  
  video_published = vector()
  video_views = vector()
  video_thumbnail = vector()
  video_url = vector()
  
 
  for ( i in 1:nrow(playlists) ) {
    # i = 1
    playlistID = playlists$playlist_id[i]
    playlistTitle = playlists$playlist_title[i]
    cat("Processing Playlist",i,"/",nrow(playlists),":",playlistTitle)
    
    suppressMessages({
      playlist_videos = tuber::get_playlist_video_ids(playlist_id = playlists$playlist_id[i],max_results = 500)
      video_details = tuber::get_video_details(video_ids = playlist_videos)
      video_stats = tuber::get_video_stats(video_ids = playlist_videos)
    })
    
    N = length(playlist_videos)
    cat(" ",N,"videos \n") 
    
    channel_title = c(channel_title,video_details$snippet_channelTitle )
    channel_id = c(channel_id,video_details$snippet_channelId )
    
    playlist_title = c(playlist_title,rep(playlistTitle,N))
    playlist_id = c(playlist_id,rep(playlistID,N))
    
    video_id = c(video_id,video_details$id)
    url = paste0("https://www.youtube.com/watch?v=",video_details$id)
    video_url = c(video_url,url)
    video_title = c(video_title,video_details$snippet_title)
    video_views = c(video_views,video_stats$view_count)
    video_published = c(video_published,video_details$snippet_publishedAt)
    video_thumbnail = c(video_thumbnail,sapply(video_details$snippet_thumbnails, function(x) x[["medium"]][["url"]]))
    
  }
  
  video_views = as.integer(video_views)
  videos = data.frame(
    channel_title,channel_id,
    playlist_title,playlist_id,
    video_title,video_id,video_published,video_views,video_thumbnail,video_url
  )
  
  # Apply column transformations  
  videos$video_year = as.integer( lubridate::year(videos$video_published) )
  videos$video_published = as.Date(videos$video_published)
  # Trim Video Title
  videos$video_title = gsub("\\s+", " ", videos$video_title)
  videos$video_title = trimws(videos$video_title)
  
  videos$video_days = as.integer( 1 + as.Date(Sys.Date()) - videos$video_published ) 
  videos$video_performance = round( videos$video_views / videos$video_days, 2) 
  
  return( videos )
}
