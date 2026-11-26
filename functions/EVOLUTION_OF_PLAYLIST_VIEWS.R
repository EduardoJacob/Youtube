
EVOLUTION_OF_PLAYLIST_VIEWS = function(playlist) {
  
  # Start working with YTAnalytics package 
  token = AUTHENTICATE_YTANALYTICS()
  
  Views = YTAnalytics::playlist_stats(
    playlistId = playlist
    ,
    # metrics = "views",
    # dimensions = "day",            
    # startDate = "2018-10-20",     
    # endDate = as.character(Sys.Date()), 
    token = token
    # sort = "day",
    # maxResults = 10000
  )
  
}
