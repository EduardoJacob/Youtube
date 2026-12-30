
AUTHENTICATE_TUBER = function() { 
  YOUTUBE_API_KEY = Sys.getenv("YOUTUBE_API_KEY")
  YOUTUBE_CLIENT_ID = Sys.getenv("YOUTUBE_CLIENT_ID")
  YOUTUBE_CLIENT_SECRET = Sys.getenv("YOUTUBE_CLIENT_SECRET")
  
  setwd("./oauth_tuber")
  tuber::yt_oauth(YOUTUBE_CLIENT_ID,YOUTUBE_CLIENT_SECRET)
  tuber::yt_set_key(YOUTUBE_API_KEY)
  setwd("..")
  
}
