
GET_CHANNEL_PLAYLISTS = function(channel_id,exclude_playlists) {
  # channel_id = YOUTUBE_CHANNEL_ID
  playlists = tuber::list_playlists(channel_id=channel_id,max_results = 500) 
 
  playlists = data.frame(playlist_id = playlists$playlist_id,playlist_title = playlists$title)
  
  # Create the regex pattern
  exclude_playlists = paste(exclude_playlists, collapse = "|")
  # Exclude playlists that match the pattern
  playlists = playlists[!grepl(exclude_playlists, playlists$playlist_title), ]
  # Sort by Playlist Title 
  playlists = playlists[ order(playlists$playlist_title), ]
  # Reset Row Numbers
  row.names(playlists) = NULL
  
  return(playlists)
}
