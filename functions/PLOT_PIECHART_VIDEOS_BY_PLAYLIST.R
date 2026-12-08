
PLOT_PIECHART_VIDEOS_BY_PLAYLIST = function(videos) {
  # Neither ggplot2 nor normal barplot supports color emojis
  videos_by_playlist = data.frame(table(videos$playlist_title))
  names(videos_by_playlist) = c("playlist_title","Count")
  
  # Create the plotly pie chart
  p = plotly::plot_ly(
    data = videos_by_playlist,
    labels = ~playlist_title,  # Set the slice labels
    values = ~Count,           # Set the slice sizes
    type = "pie",
    marker = list(line = list(color = 'black', width = 1)) # Retains the black border
  ) |>
    plotly::layout(
      title = "Total Videos by Playlist",
      showlegend = TRUE,
      margin = list(l = 50, r = 50, b = 50, t = 80) # Increases margins (in pixels)
    )
  
  # Display the plot 
  p
}
