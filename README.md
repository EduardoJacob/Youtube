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

# YouTube Automation & Analysis Project Summary

## Overview

This is an **R-based automation project** designed to interact with the
YouTube platform using the `tuber` and `YTAnalytics` packages. The
project enables users to:

- Analyze YouTube channel statistics and performance
- Download videos, audio, captions, thumbnails, and AI-generated
  summaries
- Create visualizations of channel growth and content distribution
- Manage playlists and video metadata
- Process Infinifactory simulation videos

------------------------------------------------------------------------

## Project Structure

    Youtube/
    ├── scripts/                    # Main executable scripts
    │   ├── youtube.01.ChannelStats.R    # Channel statistics & analytics
    │   ├── youtube.02.PlaylistExplorer.R # Playlist-focused workflow
    │   └── youtube.03.Downloads.R       # Music/audio download workflow
    ├── functions/                  # Reusable function library (25 functions)
    │   ├── AUTHENTICATE_*.R        # Authentication functions
    │   ├── CREATE_SUBFOLDERS.R     # Folder management
    │   ├── DOWNLOAD_*.R            # Download utilities
    │   ├── GET_*.R                 # Data retrieval functions
    │   ├── MERGE_VIDEOS_WITH_CAPTIONS.R  # Data merging
    │   ├── PLOT_*.R                # Visualization functions
    │   ├── PROCESS_INFINIFACTORY_VIDEOS.R  # Specialized processing
    │   ├── REMOVE_TIMESTAMPS_FROM_CAPTIONS.R  # Caption cleaning
    │   ├── RENAME_VIDEO_TITLES.R    # Metadata updates
    │   └── SANITIZE_FILENAME.R      # Filename sanitization
    ├── project_summary.md          # This file
    └── tools/                      # External binaries (yt-dlp, ffmpeg, etc.)

------------------------------------------------------------------------

## Main Scripts

### 1. `youtube.01.ChannelStats.R` - Channel Statistics & Analytics

**Purpose:** Comprehensive channel analysis and visualization

**Key Operations:** - Authenticates with YouTube API via Tuber package -
Retrieves all channel videos and playlists - Generates bar plots and pie
charts showing video distribution by playlist - Creates detailed
statistics grouped by playlist (total views, average views, upload
dates) - Visualizes uploads per year and playlist using interactive
Plotly charts - Processes Infinifactory simulation videos - Tracks
evolution of channel views over time

**Main Functions Called:** - `GET_CHANNEL_PLAYLISTS()` - List all
playlists excluding specified ones - `GET_VIDEOS_FROM_PLAYLISTS()` -
Retrieve video details from playlists -
`PLOT_BARPLOT_VIDEOS_BY_PLAYLIST()` - Bar chart visualization -
`PLOT_PIECHART_VIDEOS_BY_PLAYLIST()` - Pie chart visualization -
`EVOLUTION_OF_MY_VIEWS()` - View growth over time with Plotly dual-axis

------------------------------------------------------------------------

### 2. `youtube.02.PlaylistExplorer.R` - Playlist-Focused Workflow

**Purpose:** Deep dive into a specific playlist with full content
processing

**Key Operations:** - Authenticates with YouTube API - Selects and
processes a specific playlist (e.g., “R Programming”, “Matematica”) -
Creates organized subfolder structure for thumbnails, captions,
summaries, videos, audios - Downloads video thumbnails and creates grid
visualization - Downloads captions via both Tuber and yt-dlp methods -
Downloads audio files using yt-dlp - Starts LM Studio AI assistant
terminal - Generates video summaries using AI

**Main Functions Called:** - `GET_PLAYLIST_TITLE()` - Get playlist name
from ID - `CREATE_SUBFOLDERS()` - Create organized folder structure -
`GET_CAPTIONS_FROM_PLAYLIST()` - Retrieve caption IDs for all videos -
`DOWNLOAD_THUMBNAILS()` - Download and grid thumbnails -
`UPDATE_TOOLS()` - Update yt-dlp and deno -
`DOWNLOAD_CAPTIONS_WITH_TUBER()` / `DOWNLOAD_CAPTIONS_WITH_YT_DLP()` -
Caption downloads - `DOWNLOAD_VIDEOS_WITH_YT_DLP()` - Video downloads -
`DOWNLOAD_AUDIOS_WITH_YT_DLP()` - Audio extraction -
`DOWNLOAD_SUMMARIES_FROM_LMSTUDIO()` - AI-generated summaries

------------------------------------------------------------------------

### 3. `youtube.03.Downloads.R` - Music/Audio Download Workflow

**Purpose:** Download music playlists and manage metadata/lyrics

**Key Operations:** - Interactive dialog to input YouTube URL (playlist
or single video) - Detects if content is a playlist or individual
video - Checks for chapters in video description - Creates output folder
with album cover - Downloads audio files - Inserts metadata (artist,
album, track number, title) using ffmpeg - Applies lyrics to MP3 files
using ffmpeg ID3 tags - Opens Explorer to verify and optionally
mass-rename files

**Main Functions Called:** - `DOWNLOAD_FROM_YOUTUBE_ASK_VALUES()` -
Interactive input dialog - `DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER()` -
Create output folder with cover - `DOWNLOAD_FROM_YOUTUBE()` - Download
audio files - `DOWNLOAD_FROM_YOUTUBE_MASS_RENAME()` - Batch rename
numbered tracks - `DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA()` - Add ID3
tags with ffmpeg

------------------------------------------------------------------------

## Functions Library (25 Functions)

### Authentication Functions

| Function | Description |
|----|----|
| `AUTHENTICATE_TUBER()` | Authenticates with YouTube Data API v3 using OAuth credentials |
| `AUTHENTICATE_YTANALYTICS()` | Authenticates with YouTube Reporting API for analytics data |

### Data Retrieval Functions

| Function | Description |
|----|----|
| `GET_CHANNEL_PLAYLISTS()` | Lists all channel playlists, excluding specified ones |
| `GET_PLAYLIST_TITLE()` | Retrieves playlist title from playlist ID |
| `GET_CAPTIONS_FROM_PLAYLIST()` | Gets caption IDs for all videos in a playlist |
| `GET_VIDEOS_FROM_PLAYLISTS()` | Fetches video details (title, views, published date, thumbnail, URL) from playlists |
| `GET_CHANNEL_VIDEOS()` | Lists all videos from a channel (has known API bug with duplicates) |

### Download Functions

| Function | Description |
|----|----|
| `DOWNLOAD_THUMBNAILS()` | Downloads and displays thumbnails in a grid layout |
| `DOWNLOAD_CAPTIONS_WITH_TUBER()` | Downloads captions via tuber package (SBV format) |
| `DOWNLOAD_CAPTIONS_WITH_YT_DLP()` | Downloads captions via yt-dlp (SRT format) |
| `DOWNLOAD_VIDEOS_WITH_YT_DLP()` | Downloads video files using yt-dlp |
| `DOWNLOAD_AUDIOS_WITH_YT_DLP()` | Extracts audio directly from YouTube using yt-dlp |
| `DOWNLOAD_AUDIOS_WITH_FFMPEG()` | Extracts audio from existing videos using ffmpeg |
| `DOWNLOAD_SUMMARIES_FROM_LMSTUDIO()` | Generates AI summaries and tags using LM Studio |

### Folder Management Functions

| Function | Description |
|----|----|
| `CREATE_SUBFOLDERS()` | Creates organized subfolder structure for playlist content |

### Data Processing Functions

| Function | Description |
|----|----|
| `MERGE_VIDEOS_WITH_CAPTIONS()` | Joins video data with caption information, handling missing captions |
| `REMOVE_TIMESTAMPS_FROM_CAPTIONS()` | Cleans captions by removing timestamp lines and formatting issues |
| `RENAME_VIDEO_TITLES()` | Updates video titles via YouTube API for specific playlists |

### Visualization Functions

| Function | Description |
|----|----|
| `PLOT_BARPLOT_VIDEOS_BY_PLAYLIST()` | Creates bar chart showing video count by playlist |
| `PLOT_PIECHART_VIDEOS_BY_PLAYLIST()` | Creates pie chart showing video distribution by playlist |

### Analytics Functions

| Function | Description |
|----|----|
| `EVOLUTION_OF_MY_VIEWS()` | Plots cumulative views and uploads over time using Plotly dual-axis |
| `EVOLUTION_OF_PLAYLIST_VIEWS()` | Retrieves analytics for a specific playlist (incomplete implementation) |

### Utility Functions

| Function | Description |
|----|----|
| `SANITIZE_FILENAME()` | Removes invalid Windows characters from filenames |
| `PROCESS_INFINIFACTORY_VIDEOS()` | Specialized processing for Infinifactory simulation videos (extracts block count) |

------------------------------------------------------------------------

## Key Features

### 1. Multi-Source Authentication

- Supports both OAuth flow and API key authentication
- Handles credentials via environment variables or Windows Credential
  Manager

### 2. Dual Download Methods

- **Tuber package:** For captions in SBV format
- **yt-dlp:** For videos, audio extraction, and SRT captions (more
  reliable)

### 3. AI Integration

- Uses LM Studio for generating video summaries and tags
- Prompts are customizable via function parameters

### 4. Metadata Management

- Downloads album covers as JPG files
- Inserts comprehensive ID3 tags using ffmpeg
- Supports mass renaming for organized music libraries

### 5. Visualization Capabilities

- Interactive Plotly charts with dual-axis support
- Grid layout for thumbnail galleries
- Color-coded playlist visualizations

### 6. Error Handling

- Checks for existing files before downloading (avoids duplicates)
- Graceful handling of missing captions
- Try-catch blocks for API failures

------------------------------------------------------------------------

## Dependencies & Tools

### R Packages Used:

- `tuber` - YouTube Data API v3 client
- `YTAnalytics` - YouTube Reporting API client
- `plotly` - Interactive visualizations
- `magick` - Image manipulation and thumbnails
- `dplyr` - Data manipulation
- `lubridate` - Date handling
- `stringr` - String operations
- `countrycode` - Country name conversion
- `aitools` - LM Studio API calls
- `svDialogs` - Interactive dialogs
- `fs`, `tools`, `magick`, `imager` - File operations

### External Tools Required:

- `yt-dlp.exe` - Video/audio download tool
- `ffmpeg.exe` - Audio extraction and metadata insertion
- `deno.exe` - JavaScript runtime for LM Studio
- `LMstudioStart.ps1` - LM Studio launcher script

------------------------------------------------------------------------

## Typical Workflow

### For Channel Analysis:

1.  Run `youtube.01.ChannelStats.R`
2.  Authenticate with YouTube API
3.  Review playlist statistics and visualizations
4.  Analyze view evolution over time

### For Playlist Processing:

1.  Run `youtube.02.PlaylistExplorer.R`
2.  Select target playlist
3.  Automatic folder creation
4.  Download thumbnails, captions, videos, audio
5.  Generate AI summaries
6.  Review results in organized folders

### For Music Downloads:

1.  Run `youtube.03.Downloads.R`
2.  Input YouTube URL via dialog
3.  Download and organize music
4.  Add metadata and lyrics
5.  Verify in Explorer

------------------------------------------------------------------------

## Notes & Known Issues

- **Caption Handling:** Videos without captions are handled gracefully
  (track_kind = NA)
- **LM Studio:** Requires manual startup via PowerShell script
- **Lyrics Feature:** Currently disabled
  (`stop("Lyrics not working yet")`)

------------------------------------------------------------------------

## Configuration

### Required Environment Variables:

``` bash
YOUTUBE_CHANNEL_ID     # Your YouTube channel ID
YOUTUBE_CLIENT_ID      # OAuth client ID from Google Cloud
YOUTUBE_CLIENT_SECRET  # OAuth client secret
YOUTUBE_API_KEY        # API key for tuber package
```

Set these in `.Renviron` file or use `keyring::key_set()` for Windows
Credential Manager.

------------------------------------------------------------------------

## Project Goals

This project serves as a comprehensive YouTube automation toolkit that:

1.  **Monitors** channel growth and performance metrics
2.  **Archives** content with full metadata (videos, audio, captions,
    thumbnails)
3.  **Analyzes** content distribution across playlists
4.  **Summarizes** video content using AI
5.  **Organizes** downloads into a structured folder hierarchy
6.  **Visualizes** channel statistics for insights

------------------------------------------------------------------------

*Generated: November 28, 2026*
