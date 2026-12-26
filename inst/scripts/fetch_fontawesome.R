## Download the Font Awesome Free desktop release (pinned version) and copy
## the three bundled OTF fonts (solid, regular, brands) plus the license.
version <- "7.3.1"
url <- sprintf(
    "https://github.com/FortAwesome/Font-Awesome/releases/download/%s/fontawesome-free-%s-desktop.zip",
    version, version
)
prefix <- sprintf("fontawesome-free-%s-desktop", version)
dest_dir <- file.path("inst", "fonts")
dir.create(dest_dir, recursive = TRUE, showWarnings = FALSE)

tmp_zip <- tempfile(fileext = ".zip")
tmp_dir <- tempfile()
dir.create(tmp_dir)
on.exit(unlink(c(tmp_zip, tmp_dir), recursive = TRUE), add = TRUE)

message("Downloading Font Awesome Free ", version, " from: ", url)
utils::download.file(url, tmp_zip, mode = "wb", quiet = TRUE)

files <- c(
    solid = "fa-solid-900.otf",
    regular = "fa-regular-400.otf",
    brands = "fa-brands-400.otf"
)
src_names <- c(
    solid = "Font Awesome 7 Free-Solid-900.otf",
    regular = "Font Awesome 7 Free-Regular-400.otf",
    brands = "Font Awesome 7 Brands-Regular-400.otf"
)

for (style in names(files)) {
    entry <- sprintf("%s/otfs/%s", prefix, src_names[[style]])
    utils::unzip(tmp_zip, files = entry, exdir = tmp_dir)
    src <- file.path(tmp_dir, entry)
    if (!file.exists(src)) stop("Missing font in archive: ", entry)
    file.copy(src, file.path(dest_dir, files[[style]]), overwrite = TRUE)
    message("Saved ", file.path(dest_dir, files[[style]]))
}

license_entry <- sprintf("%s/LICENSE.txt", prefix)
utils::unzip(tmp_zip, files = license_entry, exdir = tmp_dir)
src_license <- file.path(tmp_dir, license_entry)
if (file.exists(src_license)) {
    file.copy(src_license, file.path(dest_dir, "FontAwesome-LICENSE.txt"),
              overwrite = TRUE)
}
