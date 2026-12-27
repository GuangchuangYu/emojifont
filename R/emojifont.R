.ef_state <- new.env(parent = emptyenv())

#' @importFrom sysfonts font_add
#' @importFrom showtext showtext_auto
#' @importFrom proto proto
#' @importFrom tools file_path_sans_ext
efproto <- proto(expr={
    get_path <- function(., type = "emoji") {
        folder <- switch(type,
                         emoji = "emoji_fonts",
                         fontawesome = "fonts",
                         stop("unknown font type: ", type))
        system.file(folder, package = "emojifont")
    }
    list_fonts <- function(., type = "emoji") {
        files <- list.files(get_path(type = type))
        files[grepl("\\.(ttf|otf|ttc)$", files, ignore.case = TRUE)]
    }
    load_font <- function(., font, type = "emoji", family = NULL) {
        path <- file.path(get_path(type = type), font)
        if (!file.exists(path)) {
            stop("font doesn't exist: ", font)
        }
        if (is.null(family)) {
            family <- file_path_sans_ext(basename(font))
        }
        if (!family %in% .ef_state$loaded) {
            font_add(family, regular = path)
            .ef_state$loaded <- c(.ef_state$loaded, family)
        }
        if (isTRUE(getOption("emojifont.auto_showtext", TRUE))) {
            showtext_auto()
        }
        if (type == "emoji") {
            .ef_state$emoji_family <- family
        }
        invisible(NULL)
    }
    search <- function(., str, type, approximate = FALSE, ignore.case = FALSE,
                       font_data = emoji_data) {
        x <- font_data[[type]]
        if (is.null(x)) stop("unknown field: ", type)
        if (approximate && nchar(str) < 3L) {
            approximate <- FALSE
        }
        match_chr <- function(v) {
            if (approximate) {
                length(agrep(str, v, ignore.case = ignore.case, fixed = TRUE)) > 0L
            } else if (ignore.case) {
                any(grepl(tolower(str), tolower(v), fixed = TRUE))
            } else {
                any(grepl(str, v, fixed = TRUE))
            }
        }
        if (is.list(x)) {
            i <- which(vapply(x, match_chr, logical(1)))
        } else {
            i <- if (approximate) {
                agrep(str, x, ignore.case = ignore.case, fixed = TRUE)
            } else if (ignore.case) {
                grep(tolower(str), tolower(x), fixed = TRUE)
            } else {
                grep(str, x, fixed = TRUE)
            }
        }
        res <- unlist(font_data$aliases[i], use.names = FALSE)
        if (is.null(res)) character(0) else res
    }
    toUnicode <- function(., aliases, font_data = emoji_data) {
        if (length(aliases) == 0L) return(character(0))
        keys <- unlist(font_data$aliases, use.names = FALSE)
        n <- if (is.list(font_data$aliases)) lengths(font_data$aliases) else rep(1L, nrow(font_data))
        values <- rep(font_data[[1]], n)
        names(values) <- keys
        unname(values[as.character(aliases)])
    }
})

#' list emoji fonts
#'
#'
#' @title list.emojifonts
#' @return emoji font files
#' @export
#' @author ygc
list.emojifonts <- function() {
    efproto$list_fonts(type='emoji')
}

#' search emoji
#'
#'
#' @title search_emoji
#' @param str string text
#' @param type one of 'aliases', 'description' and 'tags'
#' @param approximate logical; fuzzy matching (falls back to exact substring
#'   matching for patterns shorter than 3 characters)
#' @param ignore.case logical, ignore case when matching
#' @return corresponding aliases, can be used to get unicode by emoji function
#' @export
#' @author ygc
search_emoji <- function(str, type='aliases', approximate=FALSE, ignore.case=FALSE) {
    type <- match.arg(type, c('description', 'aliases', 'tags'))
    efproto$search(str=str, type=type, approximate=approximate,
                   ignore.case=ignore.case)
}

#' random emoji
#'
#'
#' @title sample_emoji
#' @param size a non-negative integer giving the number of items to choose
#' @param replace Should sampling be with replacement?
#' @return random emoji aliases, which can be converted to unicode by emoji()
#' @export
#' @examples
#' sample_emoji(3)
#' @author Guangchuang Yu
sample_emoji <- function(size, replace=FALSE) {
    x <- unlist(emoji_data$aliases, use.names = FALSE)
    sample(x, size, replace = replace)
}

#' convert emoji aliases to unicode
#'
#'
#' @title emoji
#' @param aliases aliases (character strings that are already unicode are
#'   returned unchanged)
#' @return unicode
#' @export
#' @examples
#' emoji('love_letter')
#' @author Guangchuang Yu
emoji <- function(aliases) {
    aliases <- as.character(aliases)
    res <- efproto$toUnicode(aliases=aliases, font_data=emoji_data)
    if (length(res) != length(aliases)) {
        res <- rep(res, length.out=length(aliases))
    }
    passthrough <- !is.na(aliases) & is.na(res) & grepl("[^ -~]", aliases)
    res[passthrough] <- aliases[passthrough]
    ii <- !is.na(aliases) & is.na(res)
    if (any(ii)) {
        message('Invalid: ', paste(unique(aliases[ii]), collapse=', '))
    }
    res
}

#' load emoji font
#'
#'
#' @title load.emojifont
#' @param font one of output from list.emojifonts
#' @return NULL
#' @export
#' @author ygc
load.emojifont <- function(font = NULL) {
    avail <- list.emojifonts()
    if (!is.null(font) && font %in% c("EmojiOne.ttf", "OpenSansEmoji.ttf")) {
        message("Emoji font changed to OpenMoji; using OpenMoji for rendering")
        font <- NULL
    }
    if (is.null(font)) {
        font <- "OpenMoji.ttf"
        if (!font %in% avail) {
            if (length(avail) == 0) {
                stop("No emoji font available in inst/emoji_fonts")
            }
            font <- avail[1]
        }
    } else if (!font %in% avail) {
        stop("font doesn't exist: ", font)
    }
    efproto$load_font(font = font, type = "emoji")
    invisible(NULL)
}

default_emoji_family <- function() {
    fam <- .ef_state$emoji_family
    if (is.null(fam) || !nzchar(fam)) "OpenMoji" else fam
}

ensure_emoji_font <- function() {
    if (is.null(.ef_state$emoji_family)) {
        load.emojifont()
    }
    invisible(NULL)
}

#' @importFrom utils download.file
get_emoji_data <- function(commit = "fadaeaf1f1a9be82b321316a6c5502e43138b2f6") {
    if (!requireNamespace("jsonlite", quietly = TRUE)) {
        stop("jsonlite is required to update sysdata")
    }
    url <- sprintf("https://raw.githubusercontent.com/github/gemoji/%s/db/emoji.json", commit)
    emoji_file <- tempfile(fileext='.json')
    on.exit(unlink(emoji_file), add = TRUE)
    old_timeout <- getOption("timeout")
    options(timeout = max(300, old_timeout))
    on.exit(options(timeout = old_timeout), add = TRUE)
    download.file(url, destfile=emoji_file, quiet = TRUE)
    jsonlite::fromJSON(emoji_file)
}
