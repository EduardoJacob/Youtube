
DOWNLOAD_SUMMARIES_FROM_LMSTUDIO = function(videos,summary_size=10,overwrite=F) {
  playlist_title = videos$playlist_title[1]
  
  folder_captions = file.path("youtube_captions",playlist_title)
  folder_summaries = file.path("youtube_summaries",playlist_title)
  folder_summaries_html = file.path("youtube_summaries_html",playlist_title)
  folder_tags = file.path("youtube_tags",playlist_title)  
  
  prompt_summary = paste0(
    "Give me the main topics of the following text in portuguese,",
    "with no more than ",summary_size," topics and no title.",
    "Format the result as a numbered list: "
  )
  
  prompt_tags = paste0(
    "Give me the main tags in english,",
    "up to 10 tags as comma separated words,",
    "which best describe the following captions: "
  )
  
  # Download each summary
  for ( i in 1:nrow(videos) ) {
    file_name = videos$video_title[i]
    
    path_captions = file.path(folder_captions,paste0(file_name,".",videos$language[i],".srt"))
    path_summaries = file.path(folder_summaries,paste0(file_name,".txt"))
    path_summaries_html = file.path(folder_summaries_html,paste0(file_name,".html"))
    path_tags = file.path(folder_tags,paste0(file_name,".txt"))
    
    if ( file.exists(path_summaries) ) {
      if ( overwrite ) {
        cat("Summary already exists:", path_summaries, "\n") 
        cat("Overwriting summary\n") 
      } else {
        cat("Summary already exists:", path_summaries, "\n") 
        next
      }
    }
    
    if ( !file.exists(path_captions) ) {
      cat("Cannot generate Summary due to captions not found:", path_captions, "\n") 
      next
    }
    
    captions = readLines(path_captions, warn = FALSE)
    captions = REMOVE_TIMESTAMPS_FROM_CAPTIONS(captions)
    
    cat("Downloading summary:", path_summaries, "\n")
    
    # Generate summary using LM Studio
    prompt = paste0(prompt_summary,captions)
    video_summary = aitools::lmstudio(prompt=prompt)
    video_summary = paste0(file_name, "\n", video_summary)
    writeLines(video_summary,path_summaries)
    
    # Write HTML summary with video thumbnail
    Report = data.frame(Video = videos$video_thumbnail[i], Summary = video_summary, stringsAsFactors = F) 
    html = minifunctions::printdataframe(Report,expand_images = T)
    writeLines(html,path_summaries_html)
    
    next
    
    # Not used for now, but can be useful to generate tags for each video
    if ( file.exists(path_tags) ) {
      cat("Tags already exists:", path_tags, "\n") 
      next
    } 
  
    cat("Downloading tags:", path_tags, "\n")
      
    # Generate tags using LM Studio
    prompt = paste0(prompt_tags,captions)
    video_tags = aitools::lmstudio(prompt=prompt)
    writeLines(video_tags,path_tags)
  
  }
}
