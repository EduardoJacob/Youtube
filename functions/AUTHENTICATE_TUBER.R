
AUTHENTICATE_TUBER = function() { 
  # Autentication — uses Client ID, Client Secret from Google Cloud
  # https://console.cloud.google.com/auth/clients?project=chromeextension-1606581122438
  YOUTUBE_CLIENT_ID = Sys.getenv("YOUTUBE_CLIENT_ID")
  YOUTUBE_CLIENT_SECRET = Sys.getenv("YOUTUBE_CLIENT_SECRET")
  YOUTUBE_CHANNEL_ID = Sys.getenv("YOUTUBE_CHANNEL_ID")
  YOUTUBE_API_KEY = Sys.getenv("YOUTUBE_API_KEY")
  
  setwd("./oauth_tuber")
  tuber::yt_oauth(YOUTUBE_CLIENT_ID,YOUTUBE_CLIENT_SECRET)
  tuber::yt_set_key(YOUTUBE_API_KEY)
  setwd("..")
  
  # stats = tuber::get_channel_details(channel_ids=YOUTUBE_CHANNEL_ID,simplify = TRUE)
  stats = tuber::get_my_channel(part = c("snippet", "statistics", "brandingSettings"),simplify = FALSE)
  stats_full = tuber::get_channel_details(channel_ids=YOUTUBE_CHANNEL_ID,simplify = FALSE)
  
  Banner      = stats[["items"]][[1]][["brandingSettings"]][["image"]][["bannerExternalUrl"]]
  Avatar      = stats[["items"]][[1]][["snippet"]][["thumbnails"]][["default"]][["url"]]
  AvatarHD    = stats[["items"]][[1]][["snippet"]][["thumbnails"]][["high"]][["url"]]
  Title       = stats[["items"]][[1]][["snippet"]][["title"]]
  Description = stats[["items"]][[1]][["snippet"]][["description"]]
  ChannelID   = stats[["items"]][[1]][["id"]]
  Handle      = stats[["items"]][[1]][["snippet"]][["customUrl"]]
  URL         = paste0("https://www.youtube.com/",Handle)
  Joined      = as.character( as.Date(stats[["items"]][[1]][["snippet"]][["publishedAt"]]) )
  CountryCode = stats[["items"]][[1]][["snippet"]][["country"]]
  Country     = countrycode::countrycode(CountryCode, "iso2c", "country.name")
  Views       = stats[["items"]][[1]][["statistics"]][["viewCount"]]
  Subscribers = stats[["items"]][[1]][["statistics"]][["subscriberCount"]]
  Videos      = stats[["items"]][[1]][["statistics"]][["videoCount"]]
  
  profile = c(Banner=Banner,
              Avatar=Avatar,
              Title=Title,
              Description=Description,
              ChannelID=ChannelID,
              Handle=Handle,
              URL=URL,
              Joined=Joined,
              CountryCode=CountryCode,
              Country=Country,
              Views=Views,
              Subscribers=Subscribers,
              Videos=Videos
              )
  
  profile = data.frame(profile=profile)
  
  # avatarfull = imager::load.image(Avatar) It fails
  avatarfull = magick::image_read(AvatarHD)
  plot(avatarfull)
  
  # Save Avatar to file
  download.file(
    url      = AvatarHD,
    destfile = file.path("youtube_avatars",paste0(Handle,".jpg")),
    mode     = "wb"
  )
  
  return(profile)
}
