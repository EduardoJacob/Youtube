


# Let's try Chrome DevTools
prompt = file.path("prompts","my_youtube_channel.txt")
prompt = paste(readLines(prompt, warn = FALSE), collapse = "\n")
cat(prompt)
rstudiotools::terminal(command=prompt,caption="opencode")



