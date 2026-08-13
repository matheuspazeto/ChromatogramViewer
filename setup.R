packages <- c(
  "shiny",
  "bslib",
  "ggplot2",
  "plotly",
  "glue",
  "remotes",
  "tidyr",
  "dplyr"
)

installed <- rownames(installed.packages())

for (pkg in packages) {
  if (!pkg %in% installed) {
    install.packages(pkg)
  }
}

if (!'chromatographR' %in% installed){
  remotes::install_github("https://github.com/ethanbass/chromatographR/")
}