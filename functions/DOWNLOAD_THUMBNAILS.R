
DOWNLOAD_THUMBNAILS = function(videos) {
  thumbnails_already_exists = 0
  thumbnails_downloaded = 0
  
  file_paths = vector()
  
  ncol = ceiling(sqrt(nrow(videos)))
  nrow = ceiling(nrow(videos)/ncol)
  
  download_folder = file.path("youtube_thumbnails",videos$playlist_title[1])
  
  # Download each image and store the file paths
  for ( i in 1:nrow(videos) ) {
    url = videos$video_thumbnail[i]
    
    file_name = videos$video_title[i]
    
    file_path = file.path(download_folder,paste0(file_name,".jpg"))
    if ( file.exists(file_path) ) {
      cat("Thumbnail already exists:", file_path, "\n") 
      thumbnails_already_exists = thumbnails_already_exists + 1
    } else {
      cat("Downloading thumbnail:", file_path, "\n")
      download.file(url, file_path, mode = "wb")
      thumbnails_downloaded = thumbnails_downloaded + 1
    }
    file_paths = c(file_paths,file_path)
  }
  
  cat("\nTotal thumbnails already exist:", thumbnails_already_exists, "\n")
  cat("Total thumbnails downloaded", thumbnails_downloaded, "\n")
  
  # Read the images using magick
  images = lapply(file_paths, magick::image_read)
  
  # Combine the images into a grid
  grid_image = magick::image_montage(
    do.call(c, images),
    tile = paste(ncol, nrow, sep = "x"), 
    geometry = "320x180+10+10"
  )
  
  # Display the grid image
  print(grid_image)
}
