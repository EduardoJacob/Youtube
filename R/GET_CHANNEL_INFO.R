
GET_CHANNEL_INFO = function(YOUTUBE_CHANNEL_ID) { 

  stats = tuber::get_channel_details(
    part = c("snippet", "statistics", "brandingSettings"),
    channel_ids=YOUTUBE_CHANNEL_ID,
    simplify = FALSE
  )
  
  # stats = tuber::get_my_channel(part = c("snippet", "statistics", "brandingSettings"),simplify = FALSE)
  # stats_full = tuber::get_channel_details(channel_ids=YOUTUBE_CHANNEL_ID,simplify = FALSE)
  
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
  if ( is.null(CountryCode) ) {
    CountryCode = ""
    Country = ""
  } else {
    Country = countrycode::countrycode(CountryCode, "iso2c", "country.name")
  }
  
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
  
  
  # Plot Avatar
  avatarfull = magick::image_read(AvatarHD)
  plot(avatarfull)
  
  # Save Avatar to file
  download.file(
    url      = AvatarHD,
    destfile = file.path("youtube_avatars",paste0(Handle,".jpg")),
    mode     = "wb"
  )
  
  # Save Banner to file
  download.file(
    url      = Banner,
    destfile = file.path("youtube_banners",paste0(Handle,".jpg")),
    mode     = "wb"
  )
  
  return(profile)
} 
