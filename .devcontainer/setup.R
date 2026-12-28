if (file.exists("renv.lock")) {
  renv::restore(prompt = FALSE)
}

# BH must come first: newer versions break the BiocParallel build
install.packages(
  "https://cran.r-project.org/src/contrib/Archive/BH/BH_1.87.0-1.tar.gz",
  repos = NULL,
  type = "source"
)

if (!requireNamespace("BiocManager", quietly = TRUE)) {
  install.packages("BiocManager")
}
BiocManager::install(c("recount3", "edgeR"), update = FALSE, ask = FALSE)

install.packages(
  "httpgd",
  repos = c("https://nx10.r-universe.dev", "https://cloud.r-project.org")
)

# stop with an error if anything is still missing
for (p in c("recount3", "edgeR", "httpgd")) {
  loadNamespace(p)
}
