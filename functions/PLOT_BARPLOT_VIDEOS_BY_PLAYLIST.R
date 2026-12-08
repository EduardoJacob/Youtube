
PLOT_BARPLOT_VIDEOS_BY_PLAYLIST = function(videos) {
  # Neither ggplot2 nor normal barplot supports color emojis
  videos_by_playlist = data.frame(table(videos$playlist_title))
  names(videos_by_playlist) = c("playlist_title","Count")
  
  # But Plotly supports it !
  p = plotly::plot_ly(
    data = videos_by_playlist,
    x = ~reorder(playlist_title, Count), 
    y = ~Count,
    type = "bar",
    marker = list(color = 'orange', line = list(color = 'black', width = 1))
  ) |>
    plotly::layout(
      title = "Total Videos by Playlist",
      xaxis = list(title = "", tickangle = 315),
      yaxis = list(title = "Total"),
      margin = list(l = 50, r = 50, b = 50, t = 80) # Increases margins (in pixels)
    )
  
  # Display the plot
  p
}
