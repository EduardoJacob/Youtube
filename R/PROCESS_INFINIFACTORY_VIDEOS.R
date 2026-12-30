
PROCESS_INFINIFACTORY_VIDEOS = function(videos) {
  
  infinifactory = subset(videos, grepl("Infinifactory",playlist_title))
  if ( nrow(infinifactory) == 0 ) {
    message("No Infinifactory videos found in the provided data frame.")
    return( invisible() )
  }
  
  # Convert Video Title to Title Case
  infinifactory$video_title = tools::toTitleCase(tolower(infinifactory$video_title))
  
  # Extract Number of Blocks from Infinifactory Videos
  infinifactory$Blocks = as.integer( sub(".*?(\\d+)\\s*Blocks.*", "\\1", infinifactory$video_title) )
  # Where Blocks !isNaN simplify the video title
  for ( i in 1:nrow(infinifactory) ) {
    blocks = infinifactory$Blocks[i]
    if ( !is.na(blocks) ) {
      N = nchar(as.character(blocks))
      L = nchar(infinifactory$video_title[i])
      infinifactory$video_title[i] = substring(infinifactory$video_title[i], 1, L - N - 9)
    } 
  }
  
  # Sort DataFrame
  infinifactory = infinifactory[order(infinifactory$video_title,-infinifactory$Blocks),]
  
  # Reset Row Numbers
  row.names(infinifactory) = NULL
  
  HTML = minifunctions::printdataframe(infinifactory)
  
  kableExtra::save_kable(HTML,file.path("infinifactory","infinifactory.html"))
  
}
