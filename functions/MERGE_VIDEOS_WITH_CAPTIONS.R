
MERGE_VIDEOS_WITH_CAPTIONS = function(videos,captions) {
  
  # full join videos with captions by video_id
  videos = dplyr::full_join(videos,captions, by = "video_id")
  
  #videos = videos |>
  #  dplyr::group_by(video_id) |>
  #  dplyr::filter(track_kind == max(track_kind)) |>
  #  dplyr::ungroup() |>
    # Caso existam duplicados absolutos (ex: dois 'standard' iguais), 
    # usamos o distinct para garantir unicidade por video_id
  #  dplyr::distinct(video_id, .keep_all = TRUE)
  
  # Added support for videos with no captions (track_kind is NA)
  videos = videos |>
    dplyr::group_by(video_id) |>
    dplyr::filter(
      if (all(is.na(track_kind))) TRUE
      else track_kind == max(track_kind, na.rm = TRUE)
    ) |>
    dplyr::ungroup() |>
    dplyr::distinct(video_id, .keep_all = TRUE)
  
  videos = subset(videos, select = c(channel_title,
                                     playlist_title,
                                     video_id,
                                     video_title,
                                     video_published,
                                     video_views,
                                     video_thumbnail,
                                     video_url,
                                     video_year,
                                     caption_id,
                                     language,
                                     track_kind) )
 
  return(videos)
}
