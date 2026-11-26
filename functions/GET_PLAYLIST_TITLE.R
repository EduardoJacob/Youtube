
GET_PLAYLIST_TITLE = function(playlist_id) {
  # playlist_id = "PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI"
  playlist = tuber::list_playlists(
    playlist_ids = playlist_id,
    part = "snippet",
    simplify = FALSE
  )
  
  playlist_title = playlist$items[[1]]$snippet$title
  return(playlist_title)
}
