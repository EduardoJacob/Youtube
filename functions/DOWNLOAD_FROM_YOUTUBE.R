
DOWNLOAD_FROM_YOUTUBE = function(download) {
  list2env(setNames(as.list(download$download), rownames(download)), envir = environment())
  
  # example: https://www.youtube.com/playlist?list=OLAK5uy_lOq4NjXU5q4EN0BTR67iTW7e_g_3qa5jc
  if ( url_type == "playlist" ) {
    command = "./tools/yt-dlp.exe --extract-audio "
    command = paste0(command,"--audio-format mp3 --audio-quality 0 ")
    command = paste0(command,"-P '",OutputFolder,"' ")
    command = paste0(command,"-o '%(playlist_index)02d - %(title)s.%(ext)s' '")
    command = paste0(command,youtube_url,"'")
  } 
  
  # example: https://www.youtube.com/watch?v=6wo_iXimGGM
  if ( url_type == "video_with_chapters" ) {
    command = "./tools/yt-dlp.exe --extract-audio --split-chapters "
    command = paste0(command,"--audio-format mp3 --audio-quality 0 ")
    command = paste0(command,"-P '",OutputFolder,"' ")
    command = paste0(command,"--replace-in-metadata 'section_title' '^\\d+[\\.\\s-]+' '' ")
    command = paste0(command,"-o 'chapter:%(section_number)02d - %(section_title)s.%(ext)s' '")
    command = paste0(command,youtube_url,"'")
  }
  
  # example: https://www.youtube.com/watch?v=bvW6kN8cVXQ&list=RDbvW6kN8cVXQ&start_radio=1&rv=EQ8npjaGlV4
  if ( url_type == "video" ) {
    music_name = paste0(Artist," - ",Album,".mp3")
    
    command = "./tools/yt-dlp.exe --extract-audio "
    command = paste0(command,"--audio-format mp3 --audio-quality 0 ")
    command = paste0(command,"-P '",OutputFolder,"' ")
    command = paste0(command,"-o '",music_name,"' '")
    command = paste0(command,youtube_url,"'")
  }
  
  rstudiotools::terminal(command=command,caption="YouTube")
  
}
