
DOWNLOAD_FROM_YOUTUBE_CREATE_FOLDER = function(download) {
  list2env(setNames(as.list(download$download), rownames(download)), envir = environment())
  
  # Create OutputFolder
  fs::dir_create(OutputFolder)
  
  cat("Create Folder   :", AlbumFolder, "\n")
  
  # Save Cover
  if ( download["url_type",] == "video" ) {
    cover = paste0(AlbumFolder,".jpg")
  } else {
    cover = "00.jpg"
  }
  
  filename = paste0(OutputFolder,"/",cover)
  utils::download.file(url=Cover,destfile=filename,mode = "wb")
  cat("Save Cover      :", cover, "\n")
  
  # Save youtube_url
  # (echo [InternetShortcut] & echo URL=https://www.youtube.com/watch?v=EQ8npjaGlV4) > "Analog Dreams - Tangerine Dream Tribute.url"
  url = paste0(AlbumFolder,".url")
  filename = paste0(OutputFolder,"/",url)
  filecontents = paste0("[InternetShortcut]\nURL=",youtube_url)
  writeLines(filecontents,filename)
  cat("Save YouTube URL:", url, "\n")
}
