

# f = xfunctions::XLibrary

# Install my packages from GitHub
# devtools::install_github("eduardojacob/xfunctions")
# devtools::install_github("eduardojacob/minifunctions")
# or alternatively:
# remotes::install_github("eduardojacob/xfunctions")
# pak::pak("eduardojacob/xfunctions")

# YouTube Data API v3: https://developers.google.com/youtube/v3 ( package tuber )
# YouTube Reporting API v1: https://developers.google.com/youtube/reporting/v1/reports/
# YouTube Analytics API v2: https://developers.google.com/youtube/analytics/explorer ( package YTAnalytics )

# You must define your YouTube API credentials in order to use the tuber and YTAnalytics packages. 
# You can do this by setting environment variables in your .Renviron file 
# usethis::edit_r_environ()
# YOUTUBE_USER_ID = "..."
# YOUTUBE_CHANNEL_ID = "..."
# YOUTUBE_CLIENT_ID = "..."
# YOUTUBE_CLIENT_SECRET = "..."

# Alternative:
# Read API credentials from Windows Credential Manager
# keyring::key_set("YOUTUBE_CHANNEL_ID")
# YOUTUBE_CHANNEL_ID = keyring::key_get("YOUTUBE_CHANNEL_ID")

# YOUTUBE_CHANNEL_ID = as.character( keys["YOUTUBE_CHANNEL_ID", , drop = TRUE] )
# YOUTUBE_CHANNEL_ID = Sys.getenv("YOUTUBE_CHANNEL_ID")

# my_channel = paste0("https://www.youtube.com/channel/",YOUTUBE_CHANNEL_ID)
# utils::browseURL(my_channel)
# YOUTUBE_HANDLE = "@tugastone"
# my_channel_alternate = paste0("https://www.youtube.com/",YOUTUBE_HANDLE)
# utils::browseURL(my_channel)

minifunctions::sourcefolder("R")

rstudiotools::displaymedia("screenshots")

# Authenticate with YouTube API ----
AUTHENTICATE_TUBER()

# Choose the YouTube channel ID to analyze ----
YOUTUBE_CHANNEL_ID = Sys.getenv("YOUTUBE_CHANNEL_ID")
# YOUTUBE_CHANNEL_ID = "UCM028OLkd_r-10aOZ-KeF5w" # https://www.youtube.com/@Primordial_Wave1

files <- c(
  "D:/RLIB/jquerylib/lib/3.6.0/jquery-3.6.0.js",
  "D:/RLIB/kableExtra/kePrint-0.0.1/kePrint.js"
)

file.info(files)





# Get Channel Info ----
channel_info = GET_CHANNEL_INFO(YOUTUBE_CHANNEL_ID)
minifunctions::printdataframe(channel_info,expand_images = TRUE)

# Get Channel Videos ----
# All Videos are on the Channel Playlist Default
channel_videos = GET_CHANNEL_VIDEOS(YOUTUBE_CHANNEL_ID)



# Get Channel Playlists ----
# Private Playlists will not shown here
playlists = GET_CHANNEL_PLAYLISTS(YOUTUBE_CHANNEL_ID)
playlist_videos = GET_VIDEOS_FROM_PLAYLISTS(playlists)
# List duplicated: videos in more than one playlist
playlist_videos[duplicated(playlist_videos$video_id),]
total_views = sum( subset(playlist_videos, channel_id == YOUTUBE_CHANNEL_ID )$video_views ) 


# Rename video titles ----
# RENAME_VIDEO_TITLES(playlist_videos,playlist="📜 NotebookLM",old_str="NotebookLM",new_str="Gemini Notebook")




# Number of Videos by Playlist ----
# minifunctions::tableprop(videos$playlist_title)
playlists$playlist_count = as.integer( table(playlist_videos$playlist_title) )
minifunctions::printdataframe(playlists)


# Generate Plots ----
PLOT_BARPLOT_VIDEOS_BY_PLAYLIST(playlist_videos)

PLOT_PIECHART_VIDEOS_BY_PLAYLIST(playlist_videos)

# List my total uploads by year ----
minifunctions::tableprop(playlist_videos$video_year)


# Statistics by playlist ----
playlist_summary <- playlist_videos |>
  dplyr::group_by(playlist_title) |>
  dplyr::summarise(
    total_videos = dplyr::n(),
    total_views = sum(video_views, na.rm = TRUE),
    average_views = mean(video_views, na.rm = TRUE),
    min_video_published = min(video_published, na.rm = TRUE),
    max_video_published = max(video_published, na.rm = TRUE),
    # Calculate elapsed days
    # elapsed_days = 1 + as.numeric(difftime(max_video_published, min_video_published, units = "days"))
    elapsed_days = as.numeric(difftime(Sys.Date(), min_video_published, units = "days"))
 ) |>
  dplyr::ungroup()

# playlist_summary order by average_views
playlist_summary <- playlist_summary |>
  dplyr::arrange(dplyr::desc(average_views))

minifunctions::printdataframe(playlist_summary)


# Barplot Uploads per year and Playlist
library(dplyr)
library(plotly)
library(scales)

df <- playlist_videos %>%
  count(video_year, playlist_title, name = "total") %>%
  mutate(
    label = substr(playlist_title, 1, 1)
  )

plot_ly(
  df,
  x = ~video_year,
  y = ~total,
  color = ~playlist_title,
  colors = hue_pal()(n_distinct(df$playlist_title)),
  type = "bar",
  text = ~label,
  textposition = "inside",
  insidetextanchor = "middle",
  textfont = list(color = "white",size = 50)
) %>%
  layout(
    title = list(
      text = "Number of videos by year and playlist",
      font = list(size = 40,weight = "bold"),
      x = 0.5,
      y = 0.96,
      xanchor = "center"
    ),
    barmode = "stack",
    xaxis = list(
      title = list(
        text = "Year",
        font = list(size = 25)
      ),
      tickfont = list(size = 25)
    ),
    
    yaxis = list(
      title = list(
        text = "Number of videos",
        font = list(size = 25)
      ),
      tickfont = list(size = 25)
    ),
    legend = list(
      x = 0,
      y = 0.94,
      xanchor = "left",
      yanchor = "top",
      bgcolor = "rgba(255,255,255,0.7)",
      font = list(size = 25)
    )
  )

 
# Process Infinifactory Videos ----
PROCESS_INFINIFACTORY_VIDEOS(playlist_videos)

# Evolution of my Views over time ----
EVOLUTION_OF_VIEWS(playlist_videos,fromDate="2025-11-01")


# subscriptions = tuber::list_subscriptions(my_subscribers=T)






