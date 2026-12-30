
DOWNLOAD_FROM_YOUTUBE_MASS_RENAME = function(download) {
  list2env(setNames(as.list(download$download), rownames(download)), envir = environment())
  
  if ( url_type == "video" ) {
    cat("No need to rename a single video\n")
    return(invisible()) # No need to rename a single video
  }
   
  prefix = paste0(AlbumFolder," - ")
  command = paste0("Get-ChildItem '",OutputFolder,"/*' | ")
  command = paste0(command,"Where-Object { $_.BaseName -match '^\\d{2}' } | ")
  command = paste0(command,"Rename-Item -NewName { '",prefix,"' + $_.Name }")
  rstudiotools::terminal(command=command,caption="YouTube")
  
}
