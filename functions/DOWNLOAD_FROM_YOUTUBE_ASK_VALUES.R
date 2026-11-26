
DOWNLOAD_FROM_YOUTUBE_ASK_VALUES = function(MusicFolder) {
  # MusicFolder = "C:/MEGA/Music"
  # youtube_url = "https://www.youtube.com/playlist?list=PL6ZNwyxUtD27vHO9BfveOM6lLzSBMb9tL"
  youtube_url = trimws( svDialogs::dlgInput("YouTube URL?", default = "")$res )
  youtube_url = sub("&.*", "", youtube_url)
  
  # if youtube_url contains "playlist?list="
  if (grepl("playlist?list=", youtube_url, fixed = TRUE)) {
    id = strsplit(youtube_url,"list=")[[1]][2]
    details = tuber::list_playlists(playlist_ids=id) 
    
    Album = details$title
    
    playlist_videos = tuber::get_playlist_video_ids(playlist_id = id,max_results = 500)
    video_details = tuber::get_video_details(video_ids = playlist_videos)
    Cover = video_details$snippet_thumbnails[[1]][["standard"]][["url"]]
    
    # video_stats = tuber::get_video_stats(video_ids = playlist_videos)
    
    Channel = details$channel_title
    url_type = "playlist"
    
  } else {
  # individual video  
    id = strsplit(youtube_url,"v=")[[1]][2]
    details = tuber::get_video_details(video_id = id)
    
    Album = details$snippet_title[1]
    thumbnails = details$snippet_thumbnails[1]
    Cover = thumbnails[[1]][["standard"]][["url"]] 
    
    Channel = details$snippet_channelTitle[1]
    url_type = "video"
    
    # Check for chapters
    desc = details$snippet_description[1]
    # Regex to find timestamps (e.g., 0:00, 12:34, 1:02:03)
    # It checks for at least two timestamps, as YouTube requires 3+ for chapters
    if ( stringr::str_count(desc, "\\d{1,2}:\\d{2}") >= 3 ) url_type = "video_with_chapters"
  }
  
  # cat( cli::rule(left = url_type, col = "blue"),"\n" )
  
  img = magick::image_read(Cover) 
  # print(img) - In the Viewer Pane - doesn't scale
  plot(img) # In the Plot pane - scales better
  
  Artist = trimws( svDialogs::dlgInput("Album Artist?", default = Channel)$res )
  Album = sub("^Album - ", "", Album)
  Album = trimws( svDialogs::dlgInput("Album Name?", default = Album)$res )
  AlbumFolder = paste0(Artist," - ",Album)
  AlbumFolder = SANITIZE_FILENAME(AlbumFolder)
  OutputFolder = paste0(MusicFolder,"/",AlbumFolder)
 
  download = c(MusicFolder = MusicFolder,
               youtube_url = youtube_url,
               url_type = url_type,
               Artist = Artist,
               Album = Album,
               Cover = Cover,
               AlbumFolder = AlbumFolder,
               OutputFolder = OutputFolder
               )
             
  download = data.frame(download=download)
  print(download)
  
  return(download)
}
