 

# Load Functions ----
minifunctions::sourcefolder("functions")


# Authenticate with YouTube API ----
AUTHENTICATE_TUBER()


# Select Playlist to Process ---- 
playlists = c(
  "Matematica" = "PLFnYrWTRU6bg",
  "R Programming" = "PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI",
  "Explain" = "PLFnYrWTRU6bg",
  "Bitalk" = "PLJXXAitj1PMAQNZiAe-TRLof3wky4kMT8",
  "Primordial Wave Channel Playlist" = "UUM028OLkd_r-10aOZ-KeF5w"
)

playlist = utils::select.list(
  choices=names(playlists),
  title = "Select Playlist",
  graphics = TRUE
)

playlist = playlists[playlist]
playlist_title = GET_PLAYLIST_TITLE(playlist)
playlist_title = SANITIZE_FILENAME(playlist_title)

CREATE_SUBFOLDERS(playlist_title)

# Get Captions IDs ----
captions = GET_CAPTIONS_FROM_PLAYLIST(playlist)
videos = GET_VIDEOS_FROM_PLAYLISTS(data.frame(playlist_id=playlist, playlist_title=playlist_title))
videos = MERGE_VIDEOS_WITH_CAPTIONS(videos,captions)
videos$video_title = SANITIZE_FILENAME(videos$video_title)
table(videos$language)

# Download Thumbnails and Plot Thumbnails Grid ----
DOWNLOAD_THUMBNAILS(videos)

# UPDATE_TOOLS()

DOWNLOAD_CAPTIONS_WITH_TUBER(videos)

DOWNLOAD_CAPTIONS_WITH_YT_DLP(videos)

DOWNLOAD_VIDEOS_WITH_YT_DLP(videos)

# using ffmpeg Requires that the videos exist in the youtube_videos folder
# and also requires that we know in advance the audio format of the video. 
# DOWNLOAD_AUDIOS_WITH_FFMPEG(videos) 

# Because of that is better to use yt-dlp to download the audio directly from youtube.
DOWNLOAD_AUDIOS_WITH_YT_DLP(videos) 



# Start LM Studio ----
# terminal_list = rstudioapi::terminalList()
# for (terminal_id in terminal_list) rstudioapi::terminalKill(terminal_id)
# rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio",verbose=T)
rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio",verbose=T)

# DOWNLOAD_SUMMARIES_FROM_LMSTUDIO(videos,summary_size=20,overwrite=T)
DOWNLOAD_SUMMARIES_FROM_LMSTUDIO(videos)


# html_file = paste0("./youtube_summaries/",playlist_title,".html")
# Print Video Summaries all at once ----
# N = nrow(summaries)
# Report = data.frame(Video = videos$video_thumbnail[1:N], Summary = summaries$summary, stringsAsFactors = F) 
# html = minifunctions::printdataframe(Report,expand_images = T)
# writeLines(html,html_file)







