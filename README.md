YouTube Data Analysis with R
================

<!-- README.md is generated from README.Rmd. Please edit that file  -->

<p align="center">

<img src="images/R Programming.png" alt="R Programming" width="600">
</p>

take a look at my youtube playlist with R Tutorials:

------------------------------------------------------------------------

<https://www.youtube.com/playlist?list=PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI>

------------------------------------------------------------------------

# YouTube Analytics & Automation Project - R Summary

## Overview

This is an **R-based toolkit for YouTube channel management, analytics,
and content automation**. The project leverages the `tuber` package for
YouTube Data API v3 interactions, `YTAnalytics` for reporting APIs, and
integrates with external tools like `yt-dlp`, `ffmpeg`, and `LM Studio`
for content processing.

------------------------------------------------------------------------

## Project Structure

    Youtube/
    ├── R/                          # Main executable scripts
    │   ├── SETUP.R                # Project initialization
    │   ├── youtube.01.ChannelStats.R    # Channel statistics analysis
    │   ├── youtube.02.PlaylistExplorer.R # Playlist content processing
    │   ├── youtube.03.MusicDownloads.R  # Music download workflow
    │   └── opencode_chrome_devtools.R      # AI agent integration
    ├── functions/                 # Reusable function library
    │   ├── AUTHENTICATE_TUBER.R           # YouTube API authentication
    │   ├── AUTHENTICATE_YTANALYTICS.R     # Analytics API authentication
    │   ├── GET_CHANNEL_INFO.R             # Channel metadata retrieval
    │   ├── GET_CHANNEL_VIDEOS.R           # Channel video listing
    │   ├── GET_CHANNEL_PLAYLISTS.R        # Channel playlist listing
    │   ├── GET_CAPTIONS_FROM_PLAYLIST.R   # Caption ID extraction
    │   ├── GET_VIDEOS_FROM_PLAYLISTS.R    # Video details from playlists
    │   ├── GET_PLAYLIST_TITLE.R           # Playlist title lookup
    │   ├── MERGE_VIDEOS_WITH_CAPTIONS.R   # Data merging utilities
    │   ├── DOWNLOAD_VIDEOS_WITH_YT_DLP.R  # Video downloads
    │   ├── DOWNLOAD_THUMBNAILS.R          # Thumbnail image downloads
    │   ├── DOWNLOAD_CAPTIONS_WITH_TUBER.R # Caption downloads (API)
    │   ├── DOWNLOAD_CAPTIONS_WITH_YT_DLP.R# Caption downloads (yt-dlp)
    │   ├── DOWNLOAD_AUDIOS_WITH_YT_DLP.R  # Audio extraction
    │   ├── DOWNLOAD_AUDIOS_WITH_FFMPEG.R  # Audio extraction (ffmpeg)
    │   ├── DOWNLOAD_SUMMARIES_FROM_LMSTUDIO.R  # AI-generated summaries
    │   ├── DOWNLOAD_FROM_YOUTUBE*.R       # Music download workflow
    │   ├── CREATE_SUBFOLDERS.R            # Directory management
    │   ├── PROCESS_INFINIFACTORY_VIDEOS.R # Special video processing
    │   ├── EVOLUTION_OF_VIEWS.R           # Analytics visualization
    │   ├── EVOLUTION_OF_PLAYLIST_VIEWS.R  # Playlist analytics
    │   ├── PLOT_PIECHART_VIDEOS_BY_PLAYLIST.R    # Data visualization
    │   ├── PLOT_BARPLOT_VIDEOS_BY_PLAYLIST.R     # Data visualization
    │   ├── REMOVE_TIMESTAMPS_FROM_CAPTIONS.R  # Caption cleaning
    │   ├── SANITIZE_FILENAME.R            # Filename sanitization
    │   ├── RENAME_VIDEO_TITLES.R          # Video title updates
    │   └── UPDATE_TOOLS.R                 # Tool version management
    └── opencode_project_summary.md        # This file

------------------------------------------------------------------------

## Core Functionality

### 1. **Authentication & Setup**

- **`AUTHENTICATE_TUBER()`**: Authenticates with YouTube Data API v3
  using OAuth credentials stored in environment variables or Windows
  Credential Manager.
- **`AUTHENTICATE_YTANALYTICS()`**: Sets up authentication for YouTube
  Reporting API v1 analytics data.

### 2. **Channel Information Retrieval**

- **`GET_CHANNEL_INFO(channel_id)`**: Extracts comprehensive channel
  metadata including:

  - Channel title, description, custom URL (handle)
  - Statistics: views, subscribers, video count
  - Branding assets: banner, avatar (default and HD)
  - Country information with country name lookup

- **`GET_CHANNEL_VIDEOS(channel_id)`**: Lists all videos from a
  channel’s default playlist.

- **`GET_CHANNEL_PLAYLISTS(channel_id)`**: Retrieves all public
  playlists organized by title.

### 3. **Playlist Processing**

- **`GET_CAPTIONS_FROM_PLAYLIST(playlist_id)`**: Extracts caption IDs
  for all videos in a playlist.

- **`GET_VIDEOS_FROM_PLAYLISTS(playlists)`**: Fetches detailed video
  information including:

  - Video titles, IDs, URLs, thumbnails
  - View counts, publish dates
  - Channel information
  - Derived metrics: year, days since publish, performance (views/day)

- **`GET_PLAYLIST_TITLE(playlist_id)`**: Retrieves the official playlist
  title.

### 4. **Content Download & Processing**

#### Video Downloads

- **`DOWNLOAD_VIDEOS_WITH_YT_DLP(videos)`**: Downloads videos using
  yt-dlp with options for:
  - Best video quality + audio extraction (mp4)
  - Merge output format
  - Skip existing files

#### Thumbnail Downloads

- **`DOWNLOAD_THUMBNAILS(videos)`**: Downloads all thumbnails and
  creates a grid visualization using ImageMagick.

#### Caption Downloads

- **`DOWNLOAD_CAPTIONS_WITH_TUBER(videos)`**: Downloads captions via
  YouTube API (SBV format).
- **`DOWNLOAD_CAPTIONS_WITH_YT_DLP(videos)`**: Downloads captions using
  yt-dlp (SRT format, preferred for better quality).

#### Audio Extraction

- **`DOWNLOAD_AUDIOS_WITH_YT_DLP(videos)`**: Extracts audio directly
  from YouTube as MP3.
- **`DOWNLOAD_AUDIOS_WITH_FFMPEG(videos)`**: Extracts audio from
  existing video files using ffmpeg.

### 5. **Music Download Workflow**

A complete workflow for downloading music playlists:

1.  **`DOWNLOAD_FROM_YOUTUBE_ASK_VALUES(MusicFolder)`**: Interactive
    dialog to collect:

    - YouTube URL (playlist or single video)
    - Artist name
    - Album name
    - Creates organized folder structure

2.  **`DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER(download)`**: Creates output
    directory and saves cover art.

3.  **`DOWNLOAD_FROM_YOUTUBE(download)`**: Executes yt-dlp download
    command with appropriate options based on URL type (playlist, video,
    or video with chapters).

4.  **`DOWNLOAD_FROM_YOUTUBE_MASS_RENAME(download)`**: Renames numbered
    tracks in playlists with album prefix.

5.  **`DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA(download)`**: Embeds ID3
    tags (artist, album, title, track) and cover art into MP3 files
    using ffmpeg.

### 6. **Data Processing & Merging**

- **`MERGE_VIDEOS_WITH_CAPTIONS(videos, captions)`**: Performs full join
  of video data with caption information, selecting highest quality
  caption per video.

- **`REMOVE_TIMESTAMPS_FROM_CAPTIONS(captions)`**: Cleans SRT/SBV
  captions by removing:

  - Timestamp lines (00:00:00,–\>00:00:05)
  - Subtitle sequence numbers
  - Special whitespace characters

- **`PROCESS_INFINIFACTORY_VIDEOS(videos)`**: Specialized processing for
  Infinifactory game videos:

  - Converts to title case
  - Extracts block count from titles
  - Sorts and generates HTML report

### 7. **AI Integration (LM Studio)**

- **`DOWNLOAD_SUMMARIES_FROM_LMSTUDIO(videos, summary_size=10)`**:
  Generates AI summaries and tags:
  - Reads cleaned captions
  - Prompts LM Studio for main topics (Portuguese)
  - Prompts LM Studio for tags (English)
  - Creates HTML reports with thumbnails

### 8. **Data Visualization**

#### Charts

- **`PLOT_PIECHART_VIDEOS_BY_PLAYLIST(videos)`**: Pie chart showing
  video distribution by playlist.
- **`PLOT_BARPLOT_VIDEOS_BY_PLAYLIST(videos)`**: Bar plot with orange
  bars and black borders.

#### Analytics Plots

- **`EVOLUTION_OF_VIEWS(videos, fromDate="2018-10-20")`**: Dual-axis
  Plotly chart showing:
  - Left Y: Cumulative views over time
  - Right Y: Cumulative uploads over time
- **`EVOLUTION_OF_PLAYLIST_VIEWS(playlist)`**: Template for
  playlist-specific analytics.

### 9. **Utility Functions**

- **`CREATE_SUBFOLDERS(playlist_title)`**: Creates organized directory
  structure:

  - `youtube_thumbnails/`
  - `youtube_captions/`
  - `youtube_summaries/`
  - `youtube_tags/`
  - `youtube_videos/`
  - `youtube_audios/`
  - `youtube_summaries_html/`

- **`SANITIZE_FILENAME(file_name)`**: Cleans filenames by removing:

  - Windows forbidden characters (`<>:"/\|?*,`)
  - Control characters
  - Multiple spaces
  - Trailing dots

- **`RENAME_VIDEO_TITLES(videos, playlist, old_str, new_str)`**: Updates
  video titles via YouTube API for specific playlists.

- **`UPDATE_TOOLS()`**: Updates yt-dlp and deno tools to latest
  versions.

------------------------------------------------------------------------

## Key Dependencies & Tools

### R Packages

- `tuber`: YouTube Data API v3 client
- `YTAnalytics`: YouTube Reporting API client
- `plotly`, `scales`: Interactive visualization
- `magick`: Image processing
- `aitools`: LM Studio integration
- `countrycode`: Country name lookup
- `lubridate`: Date manipulation
- `dplyr`: Data manipulation
- `stringr`: String operations
- `kableExtra`: HTML table generation
- `svDialogs`: Interactive dialogs
- `minifunctions`: Helper functions

### External Tools (in `tools/` folder)

- `yt-dlp.exe`: Video/audio/caption downloader
- `ffmpeg.exe`: Audio extraction and metadata embedding
- `deno.exe`: JavaScript runtime for AI tools

------------------------------------------------------------------------

## Main Workflows

### Workflow 1: Channel Statistics Analysis (`youtube.01.ChannelStats.R`)

1.  Authenticate with YouTube API
2.  Get channel info, videos, and playlists
3.  Generate statistics by playlist (videos, views, averages)
4.  Create visualizations (bar plots, pie charts)
5.  Process specific video collections (Infinifactory)
6.  Plot view evolution over time

### Workflow 2: Playlist Content Processing (`youtube.02.PlaylistExplorer.R`)

1.  Select playlist from predefined list
2.  Get playlist title and create subfolders
3.  Extract caption IDs for all videos
4.  Download thumbnails (grid visualization)
5.  Download captions (TUBER API or yt-dlp)
6.  Download videos with yt-dlp
7.  Extract audio with yt-dlp
8.  Generate AI summaries from LM Studio

### Workflow 3: Music Downloads (`youtube.03.MusicDownloads.R`)

1.  Authenticate with YouTube API
2.  Interactive dialog to collect URL, artist, album
3.  Create organized folder structure with cover art
4.  Download playlist as MP3 audio
5.  Mass rename tracks with album prefix
6.  Embed ID3 metadata (artist, album, title, track, cover)
7.  Optional: Apply lyrics to specific tracks

### Workflow 4: AI Agent Integration (`opencode_chrome_devtools.R`)

- Reads prompts from file
- Opens Chrome DevTools terminal
- Enables AI agent interaction for channel analysis

------------------------------------------------------------------------

## Authentication Setup

Set environment variables in `.Renviron`:

``` bash
YOUTUBE_API_KEY="your_api_key"
YOUTUBE_CLIENT_ID="your_client_id"
YOUTUBE_CLIENT_SECRET="your_client_secret"
YOUTUBE_CHANNEL_ID="your_channel_id"
```

Or use Windows Credential Manager:

``` r
keyring::key_set("YOUTUBE_CHANNEL_ID")
YOUTUBE_CHANNEL_ID = keyring::key_get("YOUTUBE_CHANNEL_ID")
```

------------------------------------------------------------------------

## Folder Structure Created by Scripts

    ./
    ├── oauth_tuber/              # Tuber API credentials
    ├── oauth_ytanalytics/        # YTAnalytics credentials
    ├── youtube_avatars/          # Channel avatars
    ├── youtube_banners/          # Channel banners
    ├── screenshots/              # Generated plots and images
    ├── infinidadfactory/         # Infinifactory video reports
    ├── youtube_thumbnails/       # Video thumbnails (grid)
    ├── youtube_captions/         # SRT/SBV caption files
    ├── youtube_summaries/        # AI-generated summary text files
    ├── youtube_summaries_html/   # HTML reports with thumbnails
    ├── youtube_tags/             # AI-generated tag lists
    ├── youtube_videos/           # Downloaded video files
    ├── youtube_audios/           # Extracted audio files
    └── powershell/               # Automation scripts (LM Studio)
        └── LMstudioStart.ps1     # LM Studio launcher

------------------------------------------------------------------------

## Notes & Features

- **Idempotent Operations**: Most download functions check for existing
  files before downloading.
- **Error Handling**: Uses `tryCatch()` and conditional checks to handle
  API errors gracefully.
- **Visualization Support**: All plots use Plotly for interactive HTML
  output.
- **Multi-language Support**: Caption downloads support multiple
  languages (SRT format preferred).
- **Chapter Support**: Videos with timestamps are detected and
  downloaded with chapter metadata.
- **AI Integration**: LM Studio local LLM integration for summaries and
  tags.
- **Git Integration**: Project uses Git version control with GitHub
  repository setup.

------------------------------------------------------------------------

## License & Attribution

This project is designed for personal YouTube channel management and
analytics. The `tuber` and `YTAnalytics` packages are required for API
access, which requires Google Cloud Platform credentials setup.
