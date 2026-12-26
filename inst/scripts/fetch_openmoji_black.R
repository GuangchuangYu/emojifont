## Download the OpenMoji Black glyph font (pinned release) and its license.
version <- "17.0.0"
url <- sprintf(
    "https://github.com/hfg-gmuend/openmoji/raw/refs/tags/%s/font/OpenMoji-black-glyf/OpenMoji-black-glyf.ttf",
    version
)
license_url <- sprintf(
    "https://raw.githubusercontent.com/hfg-gmuend/openmoji/%s/LICENSE.txt",
    version
)
dest_dir <- file.path("inst", "emoji_fonts")
dest_file <- file.path(dest_dir, "OpenMoji.ttf")
dir.create(dest_dir, recursive = TRUE, showWarnings = FALSE)
message("Downloading OpenMoji Black ", version, " from: ", url)
utils::download.file(url, dest_file, mode = "wb", quiet = TRUE)
utils::download.file(license_url, file.path(dest_dir, "OpenMoji-LICENSE.txt"),
                     mode = "wb", quiet = TRUE)
message("Saved to ", dest_file)
