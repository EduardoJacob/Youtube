
EVOLUTION_OF_MY_VIEWS = function(fromDate="2018-10-20") {
  
  # Start working with YTAnalytics package 
  token = AUTHENTICATE_YTANALYTICS()
  
  Views = YTAnalytics::channel_stats(
    metrics = "views",
    dimensions = "day",            
    startDate = "2018-10-20",     
    endDate = as.character(Sys.Date()), 
    token = token,
    sort = "day",
    maxResults = 10000
  )
  
  Views$cumulative_views = cumsum(Views$views)
  Views$views = NULL
  Views$Date = as.Date(Views$day)
  Views$day = NULL
  Views = Views[,c(2,1)]
  
  # EVOLUTION OF UPLOADED VIDEOS OVER TIME 
  Uploads = data.frame(Date = videos$video_published,Video = videos$video_title)
  Uploads = Uploads[order(Uploads$Date), ] 
  rownames(Uploads) = NULL
  
  Uploads = Uploads |>
    dplyr::count(Date, name = "uploads") |>      
    dplyr::arrange(Date) |>
    dplyr::mutate(cumulative_uploads = cumsum(uploads))
  
  Uploads$uploads = NULL
  
  # Filter fromDate
  Views = Views[Views$Date >= fromDate, ]
  Uploads = Uploads[Uploads$Date >= fromDate, ]
  
  # PLOTLY DUAL AXIS 
  
  p = plotly::plot_ly() |>
    
    # LEFT Y AXIS - cumulative views
    plotly::add_lines(
      data = Views,
      x = ~Date,
      y = ~cumulative_views,
      name = "Cumulative Views",
      yaxis ="y",
      line = list(width = 3)
    ) |>
    
    # RIGHT Y AXIS - cumulative uploads
    plotly::add_lines(
      data = Uploads,
      x = ~Date,
      y = ~cumulative_uploads,
      name = "Cumulative Uploads",
      yaxis = "y2",
      line = list(width = 3)
    ) |>
    
    plotly::layout (
      title = list(
        text = "Cumulative Views and Uploads Over Time, for TugaStone Youtube Channel",
        font = list(size = 24),
        y = 0.93,
        x = 0.5,
        xanchor = "center"
      ),
      
      xaxis = list(
        title = "Date"
      ),
      
      yaxis = list(
        title = "Cumulative Views",
        side = "left"
      ),
      
      yaxis2 = list(
        title = "Cumulative Uploads",
        overlaying = "y",
        side = "right",
        tickpadding = 10  # space between ticks and axis
      ),
      
      legend = list(
        orientation = "h",
        x = 0.5,
        xanchor = "center",
        y = -0.15
      ),
      
      margin = list(
        t = 100,
        r = 100,
        l = 100
      )  
      
    )
  
  p
  
  
}
