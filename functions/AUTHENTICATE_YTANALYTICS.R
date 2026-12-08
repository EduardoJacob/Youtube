
AUTHENTICATE_YTANALYTICS = function() {
  # file remove is now mandatory since we are working with 2 different packages that use the same .httr-oauth file.
  # file.remove(".httr-oauth")
  YOUTUBE_CLIENT_ID = Sys.getenv("YOUTUBE_CLIENT_ID")
  YOUTUBE_CLIENT_SECRET = Sys.getenv("YOUTUBE_CLIENT_SECRET")
  
  setwd("./oauth_ytanalytics")
  token = YTAnalytics::youtube_oauth(clientId = YOUTUBE_CLIENT_ID, clientSecret = YOUTUBE_CLIENT_SECRET)
  setwd("..")
  return(token) 
}
