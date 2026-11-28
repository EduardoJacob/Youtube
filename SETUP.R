

# set snippet ----
# usethis::edit_rstudio_snippets()
# Ctrl+Shift-P - Show Command Palette
rstudiotools::setcwd()
try( dev.off(dev.list()["RStudioGD"]),silent=T) # Clear Plots
rm(list=ls()) # Clear Workspace
gc()
cat("\014") # Clear Console ctrl+L
xfunctions::XLibrary("xfunctions")
# xfunctions::XFunctions("xfunctions")
help(package="xfunctions")
packageDescription("xfunctions")
# devtools::install_github("author_name/xfunctions", build_vignettes = TRUE, dependencies = TRUE)
# browseVignettes(package="xfunctions")
# vignette(package="xfunctions")
# vignette("vignette-name",package="xfunctions")
# https://cranlogs.r-pkg.org/badges/last-month/xfunctions
rstudiotools::showinfo()


usethis::use_git_ignore("tools/")

usethis::use_git()

usethis::use_github()

usethis::use_readme_rmd()

usethis::browse_github()

rstudiotools::setcwd("./screenshots")
rstudiotools::displaymedia()
rstudiotools::setcwd()


# Start LM Studio ----
rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio")

# Start opencode which runs on LM Studio ----
rstudiotools::terminal(command="opencode",caption="opencode")

prompt = "Analyze the main scripts in the folder 'scripts' and analyze all the functions in the folder 'functions' and create a summary of the project in English. The summary should be in markdown format and saved in a file called 'project_summary.md' in the root folder of the project."
rstudiotools::terminal(command=prompt,caption="opencode")







