
DOWNLOAD_FROM_YOUTUBE_INSERT_METADATA = function(download) {
  list2env(setNames(as.list(download$download), rownames(download)), envir = environment())
  
  if ( url_type == "video" ) {
    cover = file.path(OutputFolder,paste0(AlbumFolder,".jpg"))
  } else {
    cover = file.path(OutputFolder,paste0(AlbumFolder," - 00.jpg"))
  }
  
  mp3tags = list.files(OutputFolder,pattern = "\\.mp3$",full.names = FALSE)
  mp3s = list.files(OutputFolder,pattern = "\\.mp3$",full.names = TRUE)
  
  i = 1
  for (i in 1:length(mp3s)) {
    f = mp3s[i]
    tags = mp3tags[i]
    parts = unlist( stringr::str_split(tags, "-") )
    Track = as.integer(trimws( parts[3] ) )
    Title = trimws( parts[4] )
    Title = tools::file_path_sans_ext(Title)
    
    temp = tempfile(fileext = ".mp3")
    
    cmd = sprintf(
      paste(
        'tools/ffmpeg -y',
        '-i "%s"',
        '-i "%s"',
        '-map 0:a',
        '-map 1',
        '-c copy',
        '-id3v2_version 3',
        '-metadata artist="%s"',
        '-metadata album_artist="%s"',
        '-metadata album="%s"',
        '-metadata title="%s"',
        '-metadata track="%s"',
        '-metadata:s:v title="Cover"',
        '-metadata:s:v comment="Cover (front)"',
        '"%s"'
      ),
      f, cover, Artist, Artist, Album, Title, Track, temp
    )
    
    system(cmd, ignore.stdout = TRUE, ignore.stderr = TRUE)
    file.copy(temp, f, overwrite = TRUE)
    unlink(temp)
    cat("Inserting Metadata in", basename(f), "\n")
  }
}
