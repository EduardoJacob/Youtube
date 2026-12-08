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

# YouTube Data Analysis & Content Download Project Summary

## Overview

This R project is designed for comprehensive YouTube channel analysis,
video content management, and automated content processing. It combines
the `tuber` package for YouTube API access with various utility
functions for downloading videos, captions, thumbnails, and generating
AI-powered summaries using LM Studio.

------------------------------------------------------------------------

## Project Structure

    Youtube/
    ├── R/                          # Main executable scripts
    │   ├── SETUP.R                # Project initialization & environment setup
    │   ├── youtube.01.ChannelStats.R    # Channel statistics & analytics
    │   ├── youtube.02.PlaylistExplorer.R     # Playlist exploration & content download
    │   ├── youtube.03.Downloads.R         # Music/audio downloads with metadata
    │   └── opencode_chrome_devtools.R    # Chrome DevTools integration
    │
    ├── functions/                 # Reusable utility functions
    │   ├── AUTHENTICATE_TUBER.R              # YouTube API authentication (tuber)
    │   ├── AUTHENTICATE_YTANALYTICS.R        # YouTube Analytics API authentication
    │   ├── GET_CHANNEL_INFO.R                # Fetch channel details & metadata
    │   ├── GET_CHANNEL_PLAYLISTS.R           # List all channel playlists
    │   ├── GET_CHANNEL_VIDEOS.R              # Get channel video list
    │   ├── GET_CAPTIONS_FROM_PLAYLIST.R      # Extract caption IDs from playlist
    │   ├── GET_PLAYLIST_TITLE.R              # Get playlist title by ID
    │   ├── GET_VIDEOS_FROM_PLAYLISTS.R       # Fetch videos from playlists
    │   ├── MERGE_VIDEOS_WITH_CAPTIONS.R      # Join video data with captions
    │   ├── CREATE_SUBFOLDERS.R               # Create organized folder structure
    │   ├── DOWNLOAD_THUMBNAILS.R             # Download video thumbnails
    │   ├── DOWNLOAD_CAPTIONS_WITH_TUBER.R    # Download captions via tuber API
    │   ├── DOWNLOAD_CAPTIONS_WITH_YT_DLP.R   # Download captions via yt-dlp
    │   ├── DOWNLOAD_VIDEOS_WITH_YT_DLP.R     # Download videos via yt-dlp
    │   ├── DOWNLOAD_AUDIOS_WITH_YT_DLP.R     # Extract audio via yt-dlp
    │   ├── DOWNLOAD_AUDIOS_WITH_FFMPEG.R     # Convert video to audio via ffmpeg
    │   ├── REMOVE_TIMESTAMPS_FROM_CAPTIONS.R # Clean caption timestamps
    │   ├── SANITIZE_FILENAME.R               # Clean filenames for Windows compatibility
    │   ├── RENAME_VIDEO_TITLES.R             # Update video titles via API
    │   ├── UPDATE_TOOLS.R                    # Update yt-dlp and deno tools
    │   ├── DOWNLOAD_FROM_YOUTUBE_ASK_VALUES.R  # Interactive download setup
    │   ├── DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER.R    # Create output folders & save cover art
    │   ├── DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA.R  # Embed metadata in MP3 files
    │   ├── DOWNLOAD_FROM_YOUTUBE_MASS_RENAME.R     # Batch rename downloaded files
    │   ├── EVOLUTION_OF_VIEWS.R              # Plot cumulative views over time
    │   ├── EVOLUTION_OF_PLAYLIST_VIEWS.R     # Track playlist view evolution
    │   ├── PROCESS_INFINifactory_VIDEOS.R    # Specialized Infinifactory video processing
    │   └── DOWNLOAD_SUMMARIES_FROM_LMSTUDIO.R  # AI-generated video summaries
    │
    └── tools/                     # External tools (yt-dlp, ffmpeg, deno)

------------------------------------------------------------------------

## Main Scripts

### 1. SETUP.R

**Purpose:** Project initialization and environment setup

**Key Features:** - Displays project information using
`rstudiotools::showinfo()` - Initializes Git repository with GitHub
integration - Starts LM Studio terminal for AI processing - Launches
opencode agent for advanced automation

------------------------------------------------------------------------

### 2. youtube.01.ChannelStats.R

**Purpose:** Comprehensive channel analytics and statistics

**Key Features:** - Authenticates with YouTube API via
`AUTHENTICATE_TUBER()` - Fetches channel information (title,
subscribers, views, avatar, banner) - Retrieves all channel videos and
playlists - Generates visualizations: - Bar plots of videos by
playlist - Pie charts showing content distribution - Yearly upload
statistics with stacked bar charts - Analyzes Infinifactory game videos
(specialized content) - Tracks view evolution over time

**Key Functions Used:** - `GET_CHANNEL_INFO()` - Channel metadata
extraction - `GET_CHANNEL_VIDEOS()` - Video list retrieval -
`GET_CHANNEL_PLAYLISTS()` - Playlist enumeration -
`PLOT_BARPLOT_VIDEOS_BY_PLAYLIST()` - Visual analytics -
`PLOT_PIECHART_VIDEOS_BY_PLAYLIST()` - Distribution visualization -
`EVOLUTION_OF_VIEWS()` - Growth tracking

------------------------------------------------------------------------

### 3. youtube.02.PlaylistExplorer.R

**Purpose:** Interactive playlist exploration and content download

**Key Features:** - Selects playlist from predefined list (Matematica, R
Programming, Explain, Bitalk, Primordial Wave) - Creates organized
folder structure for each playlist - Downloads: - Video thumbnails (grid
visualization) - Captions (via both tuber API and yt-dlp) - Full videos
via yt-dlp - Audio extracts via yt-dlp or ffmpeg - Generates AI
summaries using LM Studio

**Workflow:** 1. Authenticate → 2. Select Playlist → 3. Create Folders →
4. Download Thumbnails → 5. Download Captions → 6. Download Videos → 7.
Extract Audios → 8. Generate Summaries

------------------------------------------------------------------------

### 4. youtube.03.Downloads.R

**Purpose:** Music/audio download with metadata embedding

**Key Features:** - Interactive YouTube URL input (playlist or single
video) - Detects video type: playlist, single video, or video with
chapters - Downloads audio in MP3 format - Creates organized folder
structure per album/artist - Embeds full metadata (artist, album, track,
title) using ffmpeg - Saves cover art as JPG - Generates .url shortcut
files for quick access

**Special Features:** - Lyrics embedding support (currently disabled) -
Chapter-aware downloads for educational content - Batch processing with
mass rename capability

------------------------------------------------------------------------

### 5. opencode_chrome_devtools.R

**Purpose:** Chrome DevTools integration for automation

**Key Features:** - Loads prompts from file for automated browser
tasks - Integrates with opencode agent for advanced scripting - Enables
headless browsing and data extraction

------------------------------------------------------------------------

## Function Categories

### Authentication Functions

| Function | Purpose | Package |
|----|----|----|
| `AUTHENTICATE_TUBER()` | YouTube API v3 authentication | tuber |
| `AUTHENTICATE_YTANALYTICS()` | YouTube Analytics API authentication | YTAnalytics |

### Data Retrieval Functions

| Function | Purpose | Returns |
|----|----|----|
| `GET_CHANNEL_INFO(channel_id)` | Channel metadata | data.frame with channel stats |
| `GET_CHANNEL_PLAYLISTS(channel_id)` | List all playlists | data.frame(playlist_id, playlist_title) |
| `GET_CHANNEL_VIDEOS(channel_id)` | Get channel videos | video details list |
| `GET_CAPTIONS_FROM_PLAYLIST(playlist_id)` | Caption IDs for playlist | captions data.frame |
| `GET_PLAYLIST_TITLE(playlist_id)` | Playlist title by ID | character string |
| `GET_VIDEOS_FROM_PLAYLISTS(playlists)` | Videos from multiple playlists | comprehensive video data.frame |

### Data Processing Functions

| Function | Purpose |
|----|----|
| `MERGE_VIDEOS_WITH_CAPTIONS(videos, captions)` | Join video data with caption info |
| `REMOVE_TIMESTAMPS_FROM_CAPTIONS(captions)` | Clean SRT/SBV timestamp lines |
| `SANITIZE_FILENAME(file_name)` | Remove invalid Windows filename characters |

### Download Functions

| Function | Purpose | Tool Used |
|----|----|----|
| `DOWNLOAD_THUMBNAILS(videos)` | Download all video thumbnails | download.file() |
| `DOWNLOAD_CAPTIONS_WITH_TUBER(videos)` | Download captions via API | tuber::download_caption() |
| `DOWNLOAD_CAPTIONS_WITH_YT_DLP(videos)` | Download captions via command line | yt-dlp.exe |
| `DOWNLOAD_VIDEOS_WITH_YT_DLP(videos)` | Download full videos | yt-dlp.exe |
| `DOWNLOAD_AUDIOS_WITH_YT_DLP(videos)` | Extract audio as MP3 | yt-dlp.exe |
| `DOWNLOAD_AUDIOS_WITH_FFMPEG(videos)` | Convert video to audio | ffmpeg.exe |

### Metadata & Organization Functions

| Function | Purpose |
|----|----|
| `CREATE_SUBFOLDERS(playlist_title)` | Create organized folder structure |
| `RENAME_VIDEO_TITLES(videos, playlist, old_str, new_str)` | Update video titles via API |
| `UPDATE_TOOLS()` | Update yt-dlp and deno to latest versions |

### Download Workflow Functions

| Function | Purpose |
|----|----|
| `DOWNLOAD_FROM_YOUTUBE_ASK_VALUES(MusicFolder)` | Interactive download setup |
| `DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER(download)` | Create output folders & save cover art |
| `DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA(download)` | Embed metadata in MP3 files |
| `DOWNLOAD_FROM_YOUTUBE_MASS_RENAME(download)` | Batch rename downloaded files |
| `DOWNLOAD_FROM_YOUTUBE(download)` | Execute download command |

### Analytics & Visualization Functions

| Function | Purpose | Output |
|----|----|----|
| `EVOLUTION_OF_VIEWS(playlist_videos, fromDate)` | Cumulative views vs uploads chart | plotly interactive plot |
| `EVOLUTION_OF_PLAYLIST_VIEWS(playlist)` | Playlist view statistics | (incomplete implementation) |
| `PLOT_BARPLOT_VIDEOS_BY_PLAYLIST(videos)` | Videos count by playlist | plotly bar chart |
| `PLOT_PIECHART_VIDEOS_BY_PLAYLIST(videos)` | Distribution pie chart | plotly pie chart |

### AI-Powered Functions

| Function | Purpose | Model |
|----|----|----|
| `DOWNLOAD_SUMMARIES_FROM_LMSTUDIO(videos, summary_size=10, overwrite=F)` | Generate video summaries & tags | LM Studio via aitools |

### Specialized Processing Functions

| Function | Purpose |
|----|----|
| `PROCESS_INFINIFACTORY_VIDEOS(playlist_videos)` | Process Infinifactory game videos (extract block counts) |

------------------------------------------------------------------------

## Dependencies

### R Packages

- **tuber** - YouTube Data API v3 client
- **YTAnalytics** - YouTube Analytics API client
- **plotly** - Interactive visualizations
- **magick** - Image processing for thumbnails
- **countrycode** - Country code lookup
- **lubridate** - Date handling
- **dplyr** - Data manipulation
- **aitools** - AI model interface (LM Studio)
- **kableExtra** - HTML table generation
- **svDialogs** - Interactive dialogs
- **fs** - File system operations
- **cli** - Console formatting
- **stringr** - String operations
- **tools** - Filename utilities

### External Tools

- **yt-dlp** - YouTube download utility
- **ffmpeg** - Media conversion and metadata embedding
- **deno** - JavaScript runtime for automation
- **LM Studio** - Local LLM server for AI summaries

------------------------------------------------------------------------

## Authentication Setup

### Required Environment Variables

``` bash
# In .Renviron file
YOUTUBE_API_KEY = "your_api_key"
YOUTUBE_CLIENT_ID = "your_client_id"
YOUTUBE_CLIENT_SECRET = "your_client_secret"
```

### Alternative: Windows Credential Manager

``` r
keyring::key_set("YOUTUBE_CHANNEL_ID")
YOUTUBE_CHANNEL_ID <- keyring::key_get("YOUTUBE_CHANNEL_ID")
```

------------------------------------------------------------------------

## Typical Workflows

### 1. Channel Analytics Workflow

``` r
# Source all functions
minifunctions::sourcefolder("functions")

# Authenticate
AUTHENTICATE_TUBER()

# Get channel data
channel_id <- Sys.getenv("YOUTUBE_CHANNEL_ID")
channel_info <- GET_CHANNEL_INFO(channel_id)
videos <- GET_CHANNEL_VIDEOS(channel_id)
playlists <- GET_CHANNEL_PLAYLISTS(channel_id)

# Generate visualizations
PLOT_BARPLOT_VIDEOS_BY_PLAYLIST(videos)
PLOT_PIECHART_VIDEOS_BY_PLAYLIST(videos)
EVOLUTION_OF_VIEWS(videos, fromDate = "2025-11-01")
```

### 2. Playlist Content Download Workflow

``` r
# Authenticate
AUTHENTICATE_TUBER()

# Define playlist
playlists <- c(
  "Matematica" = "PLFnYrWTRU6bg",
  "R Programming" = "PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI"
)

# Process playlist
playlist <- playlists["R Programming"]
playlist_title <- GET_PLAYLIST_TITLE(playlist)
CREATE_SUBFOLDERS(playlist_title)

# Download all content
captions <- GET_CAPTIONS_FROM_PLAYLIST(playlist)
videos <- GET_VIDEOS_FROM_PLAYLISTS(data.frame(playlist_id=playlist, playlist_title=playlist_title))
MERGE_VIDEOS_WITH_CAPTIONS(videos, captions)
DOWNLOAD_THUMBNAILS(videos)
DOWNLOAD_CAPTIONS_WITH_TUBER(videos)
DOWNLOAD_CAPTIONS_WITH_YT_DLP(videos)
DOWNLOAD_VIDEOS_WITH_YT_DLP(videos)
DOWNLOAD_AUDIOS_WITH_YT_DLP(videos)
DOWNLOAD_SUMMARIES_FROM_LMSTUDIO(videos)
```

### 3. Music Download Workflow

``` r
# Interactive setup
download <- DOWNLOAD_FROM_YOUTUBE_ASK_VALUES(MusicFolder = "C:/MEGA/Music")

# Create folder and save cover art
DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER(download)

# Download audio
DOWNLOAD_FROM_YOUTUBE(download)

# Insert metadata (artist, album, track, title)
DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA(download)

# Optional: Mass rename numbered files
DOWNLOAD_FROM_YOUTUBE_MASS_RENAME(download)
```

------------------------------------------------------------------------

## Key Features

### 1. Multi-Source Caption Download

- Uses both `tuber` API and `yt-dlp` for redundancy
- Supports multiple subtitle formats (SRT, SBV, VTT)
- Automatic timestamp removal for cleaner text

### 2. AI-Powered Content Processing

- Generates video summaries in Portuguese
- Extracts relevant tags automatically
- Creates HTML reports with thumbnails

### 3. Comprehensive Metadata Management

- Embeds artist, album, track, title in MP3 files
- Saves cover art as JPG
- Creates URL shortcut files for quick access

### 4. Visual Analytics Dashboard

- Bar charts for content distribution
- Pie charts for playlist breakdown
- Dual-axis plots for views vs uploads growth

### 5. Intelligent Folder Organization

- Automatic subfolder creation per playlist/album
- Prevents overwriting existing files
- Clean filename sanitization

------------------------------------------------------------------------

## Configuration Files

### .Renviron (Required)

``` bash
YOUTUBE_API_KEY = "your_api_key_here"
YOUTUBE_CLIENT_ID = "your_client_id_here"
YOUTUBE_CLIENT_SECRET = "your_client_secret_here"
YOUTUBE_CHANNEL_ID = "UCM028OLkd_r-10aOZ-KeF5w"  # Default channel
```

### tools/ Directory

Contains executable files: - `yt-dlp.exe` - Latest version
(auto-updated) - `ffmpeg.exe` - Media processing - `deno.exe` -
JavaScript automation

------------------------------------------------------------------------

## Screenshots & Documentation

The project includes a `screenshots` folder with visual documentation
of: - Channel info displays - Playlist exploration interfaces - Download
progress windows - Analytics charts and plots

Access via: `rstudiotools::displaymedia("screenshots")`

------------------------------------------------------------------------

## Notes & Limitations

1.  **Private Playlists:** Not visible in channel playlist lists
2.  **LM Studio Required:** AI summaries need local LLM server running
3.  **Windows-Specific:** Filename sanitization for Windows
    compatibility
4.  **YouTube API Quotas:** Respect rate limits when processing large
    playlists
5.  **Infinifactory Processing:** Specialized for game videos with block
    counts

------------------------------------------------------------------------

## Getting Started

1.  **Setup Environment:**

    ``` r
    source("R/SETUP.R")
    ```

2.  **Configure Credentials:**

    ``` bash
    usethis::edit_r_environ()
    # Add YOUTUBE_API_KEY, YOUTUBE_CLIENT_ID, YOUTUBE_CLIENT_SECRET
    ```

3.  **Run Analytics:**

    ``` r
    source("R/youtube.01.ChannelStats.R")
    ```

4.  **Download Playlist Content:**

    ``` r
    source("R/youtube.02.PlaylistExplorer.R")
    ```

5.  **Download Music:**

    ``` r
    source("R/youtube.03.Downloads.R")
    ```

------------------------------------------------------------------------

## License

This project is maintained by Eduardo Jacob and uses the `tuber`,
`YTAnalytics`, and other R packages under their respective licenses.
