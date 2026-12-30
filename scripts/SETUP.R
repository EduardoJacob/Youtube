
rstudiotools::showinfo()

usethis::use_git_ignore("tools/")
usethis::use_git_ignore("youtube*/")
usethis::use_git_ignore("oauth*/")

usethis::use_git()

usethis::use_github()

usethis::use_readme_rmd()

usethis::browse_github()


rstudiotools::displaymedia("screenshots")


# Start LM Studio ----
rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio")

# Start opencode which runs on LM Studio ----
# https://opencode.ai/docs
rstudiotools::terminal(command="opencode",caption="opencode")









