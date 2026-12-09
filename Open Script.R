usethis::use_git()      # say yes to commit and restart
usethis::use_github()   # creates a public repo on your GitHub and pushes
renv::init()            # freezes package versions for this project

install.packages(c("tidyverse", "quarto", "poLCA", "tidyLPA", "mclust", "cluster",
                   "factoextra", "mlogit", "logitr", "bayesm", "ChoiceModelR", "idefix",
                   "cbcTools", "support.CEs", "support.BWS", "crossdes", "shiny"))
renv::snapshot()

mr-methods/
  01-segmentation/
  02-conjoint/
  03-maxdiff/
  data/
  R/
README.md


folders <- c("01-segmentation", "02-conjoint", "03-maxdiff", "data", "R")

for (f in folders) {
  dir.create(f, showWarnings = FALSE)
  file.create(file.path(f, ".gitkeep"))   # placeholder so Git tracks the folder
}

usethis::use_readme_md()   # creates README.md and opens it for editing


seg <- read.csv("http://r-marketing.r-forge.r-project.org/data/rintro-chapter5.csv")
str(seg)
