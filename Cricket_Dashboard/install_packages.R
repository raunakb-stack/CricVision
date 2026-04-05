#!/usr/bin/env Rscript
# ============================================================
#  install_packages.R
#  Run this ONCE before launching the dashboard:
#    Rscript install_packages.R
# ============================================================

cat("Installing CricVision dependencies...\n\n")

pkgs <- c(
  "shiny",
  "shinydashboard",
  "shinyWidgets",
  "ggplot2",
  "plotly",
  "dplyr",
  "DT",
  "randomForest",
  "caret",
  "reshape2",
  "scales",
  "RColorBrewer"
)

installed <- rownames(installed.packages())
to_install <- pkgs[!pkgs %in% installed]

if (length(to_install) > 0) {
  cat("Installing:", paste(to_install, collapse=", "), "\n")
  install.packages(to_install, repos = "https://cran.r-project.org")
} else {
  cat("All packages already installed!\n")
}

cat("\n✅ Done! Run the dashboard with:\n")
cat("   shiny::runApp('.')\n")
cat("   OR: Rscript -e \"shiny::runApp('.')\" \n\n")
