
# Request Project Summarization with opencode ----

prompt = "opencode_project_summary.txt"
old_analysis = "opencode_project_summary_old.md"
new_analysis = "opencode_project_summary.md"

# Remove old analysis file if it exists
if ( file.exists(old_analysis) ) {
  file.remove(old_analysis)
  message("Old analysis file removed: ",old_analysis)
} else {
  message("No old analysis file found: ",old_analysis)
}

# Rename new analysis file to old analysis file if it exists
if ( file.exists(new_analysis) ) {
  file.rename(new_analysis,old_analysis)
  message("Analysis file renamed to: ",old_analysis)
} else {
  message("No analysis file found: ",new_analysis)
}

prompt = readLines(file.path("prompts",prompt))
prompt = paste(prompt,collapse="\n")
cat(prompt)
rstudiotools::terminal(command=prompt,caption="opencode")



diffviewer::visual_diff("opencode_project_summary_old.md","opencode_project_summary.md")









