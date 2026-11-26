
UPDATE_TOOLS = function() {
  # Update yt-dlp ----
  # Update on your current release channel (stable by default)
  rstudiotools::terminal(command = "./tools/yt-dlp.exe -U",caption = "Tools")
  
  # Switch to and update to the latest nightly build
  # rstudiotools::terminal("./tools/yt-dlp.exe --update-to nightly")
  
  # Switch to and update to the latest stable build
  # rstudiotools::terminal("./tools/yt-dlp.exe --update-to stable")
  rstudiotools::terminal(command = "./tools/deno.exe upgrade",caption = "Tools")
}
