
rstudiotools::showinfo()

usethis::use_git_ignore("tools/")
usethis::use_git_ignore("youtube*/")
usethis::use_git_ignore("oauth*/")

usethis::use_git()

usethis::use_github()

usethis::use_readme_rmd()

# https://github.com/EduardoJacob/Youtube
usethis::browse_github()

# git remote add origin https://github.com/EduardoJacob/Youtube.git
# git branch --show-current


rstudiotools::displaymedia("screenshots")


# Start LM Studio ----
rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio")

# Start opencode which runs on LM Studio ----
# https://opencode.ai/docs
rstudiotools::terminal(command="opencode",caption="opencode")









