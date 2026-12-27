`%||%` <- function(x, y) if (is.null(x)) y else x

#' search fontawesome
#'
#'
#' @title search_fontawesome
#' @param str string text
#' @param approximate logical; fuzzy matching (falls back to exact substring
#'   matching for patterns shorter than 3 characters)
#' @param ignore.case logical, ignore case when matching
#' @return corresponding aliases
#' @export
#' @author ygc
search_fontawesome <- function(str, approximate=FALSE, ignore.case=FALSE) {
    efproto$search(str=str, type='aliases', approximate=approximate,
                   ignore.case=ignore.case, font_data=fontawesome_data)
}


#' random fontawesome
#'
#'
#' @title sample_fontawesome
#' @param size a non-negative integer giving the number of items to choose
#' @param replace Should sampling be with replacement?
#' @return random fontawesome aliases, which can be converted to text by
#'   fontawesome()
#' @export
#' @examples
#' sample_fontawesome(3)
#' @author Guangchuang Yu
sample_fontawesome <- function(size, replace=FALSE) {
    x <- fontawesome_data$aliases
    if (length(x) == 0) return(character(0))
    sample(x, size, replace = replace)
}

fa_style_tokens <- c("fa-solid", "fa-regular", "fa-brands", "fa-classic",
                     "fas", "far", "fab")

fa_keys <- function(aliases) {
    aliases <- as.character(aliases)
    vapply(aliases, function(a) {
        if (is.na(a)) return(NA_character_)
        toks <- strsplit(trimws(a), "\\s+")[[1]]
        if (!length(toks) || !nzchar(toks[1])) return(NA_character_)
        f <- toks[grepl("^fa-", toks) & !toks %in% fa_style_tokens]
        if (length(f)) return(f[length(f)])
        paste0("fa-", toks[length(toks)])
    }, character(1), USE.NAMES = FALSE)
}

fa_style_hint <- function(aliases) {
    aliases <- as.character(aliases)
    vapply(aliases, function(a) {
        if (is.na(a)) return(NA_character_)
        toks <- strsplit(trimws(a), "\\s+")[[1]]
        if (any(toks %in% c("fa-regular", "far"))) return("regular")
        if (any(toks %in% c("fa-brands", "fab"))) return("brands")
        if (any(toks %in% c("fa-solid", "fas"))) return("solid")
        NA_character_
    }, character(1), USE.NAMES = FALSE)
}

#' convert fontawesome aliases to text
#'
#'
#' @title fontawesome
#' @param aliases aliases (with or without the 'fa-' prefix; CSS expressions
#'   such as 'fa-brands fa-github' are also accepted)
#' @return text
#' @export
#' @examples
#' fontawesome('fa-twitter')
#' @author ygc
fontawesome <- function(aliases) {
    aliases <- as.character(aliases)
    keys <- fa_keys(aliases)
    res <- efproto$toUnicode(aliases = keys, font_data = fontawesome_data)
    if (length(res) != length(aliases)) {
        res <- rep(res, length.out = length(aliases))
    }
    ii <- !is.na(aliases) & is.na(res)
    if (any(ii)) {
        message('Invalid: ', paste(unique(aliases[ii]), collapse=', '))
    }
    res
}

#' family names for Font Awesome icons
#'
#'
#' @title fontawesome_family
#' @param aliases fontawesome aliases
#' @param style one of 'solid', 'regular' and 'brands'; NULL uses the default
#'   style of each icon
#' @return font family names, one for each alias
#' @export
#' @examples
#' fontawesome_family(c("fa-github", "fa-user"))
#' fontawesome_family("fa-user", style = "regular")
#' @author Guangchuang Yu
fontawesome_family <- function(aliases, style = NULL) {
    aliases <- as.character(aliases)
    keys <- fa_keys(aliases)
    idx <- match(keys, fontawesome_data$aliases)
    if (!is.null(style)) {
        style <- match.arg(style, c("solid", "regular", "brands"))
    }
    hint <- fa_style_hint(aliases)
    out <- rep(NA_character_, length(aliases))
    for (i in seq_along(aliases)) {
        if (is.na(idx[i])) next
        avail <- strsplit(fontawesome_data$styles[idx[i]], ",", fixed = TRUE)[[1]]
        st <- if (!is.null(style)) style else if (!is.na(hint[i])) hint[i] else fontawesome_data$style[idx[i]]
        if (!st %in% avail) {
            if (!is.null(style) || !is.na(hint[i])) {
                message("Style '", st, "' is not available for ", aliases[i],
                        "; using '", fontawesome_data$style[idx[i]], "'")
            }
            st <- fontawesome_data$style[idx[i]]
        }
        out[i] <- paste0("fa-", st)
    }
    ii <- !is.na(aliases) & is.na(idx)
    if (any(ii)) {
        message('Invalid: ', paste(unique(aliases[ii]), collapse=', '))
    }
    out
}

#' load fontawesome
#'
#'
#' @title load.fontawesome
#' @param font optional font file in inst/fonts. NULL (default) loads the
#'   bundled Font Awesome 7 fonts (solid, regular and brands)
#' @return NULL
#' @export
#' @author ygc
load.fontawesome <- function(font = NULL) {
    if (!is.null(font) && font %in% c("fontawesome-webfont.ttf", "fontawesome-webfont.otf")) {
        message("Font Awesome font changed to Font Awesome 7; loading bundled Font Awesome 7 fonts")
        font <- NULL
    }
    if (!is.null(font)) {
        efproto$load_font(font=font, type='fontawesome', family="fontawesome-webfont")
        return(invisible(NULL))
    }
    files <- c(solid = "fa-solid-900.otf",
               regular = "fa-regular-400.otf",
               brands = "fa-brands-400.otf")
    avail <- efproto$list_fonts(type = "fontawesome")
    for (style in names(files)) {
        f <- files[[style]]
        if (!f %in% avail) stop("Font Awesome font not found: ", f)
        efproto$load_font(font = f, type = "fontawesome", family = paste0("fa-", style))
    }
    ## legacy family name, kept for backward compatibility (solid icons only)
    efproto$load_font(font = files[["solid"]], type = "fontawesome",
                      family = "fontawesome-webfont")
    invisible(NULL)
}

ensure_fontawesome_fonts <- function() {
    needed <- c("fa-solid", "fa-regular", "fa-brands")
    if (!all(needed %in% .ef_state$loaded)) {
        load.fontawesome()
    }
    invisible(NULL)
}

default_fa_style <- function(styles) {
    if ("solid" %in% styles) return("solid")
    if ("brands" %in% styles) return("brands")
    if ("regular" %in% styles) return("regular")
    styles[1]
}

get_fontawesome_data <- function(version = "7.3.1",
    base_url = sprintf("https://raw.githubusercontent.com/FortAwesome/Font-Awesome/%s/metadata", version)) {
    if (!requireNamespace("jsonlite", quietly = TRUE)) {
        stop("jsonlite is required to update sysdata")
    }
    old_timeout <- getOption("timeout")
    options(timeout = max(300, old_timeout))
    on.exit(options(timeout = old_timeout), add = TRUE)
    icons <- jsonlite::fromJSON(paste0(base_url, "/icons.json"), simplifyVector = FALSE)
    shims <- jsonlite::fromJSON(paste0(base_url, "/shims.json"), simplifyVector = FALSE)

    rows <- list()
    add_row <- function(hex, alias, style, styles, name, label) {
        rows[[length(rows) + 1L]] <<- data.frame(
            glyph = intToUtf8(strtoi(hex, 16L)),
            aliases = paste0("fa-", alias),
            html = paste0("&#x", tolower(hex), ";"),
            style = style,
            styles = paste(styles, collapse = ","),
            name = name,
            label = label,
            stringsAsFactors = FALSE
        )
    }

    icon_hex <- list()
    icon_styles <- list()
    icon_label <- list()
    for (nm in names(icons)) {
        ic <- icons[[nm]]
        hex <- ic$unicode
        if (is.null(hex) || !nzchar(hex)) next
        styles <- unlist(ic$free, use.names = FALSE)
        if (!length(styles)) styles <- unlist(ic$styles, use.names = FALSE)
        if (!length(styles)) next
        st <- default_fa_style(styles)
        lbl <- ic$label %||% nm
        icon_hex[[nm]] <- hex
        icon_styles[[nm]] <- styles
        icon_label[[nm]] <- lbl
        aliases <- c(nm, unlist(ic$aliases$names, use.names = FALSE))
        for (a in unique(aliases)) {
            add_row(hex, a, st, styles, nm, lbl)
        }
    }
    for (sh in shims) {
        if (length(sh) < 3L) next
        old <- sh[[1L]]
        prefix <- sh[[2L]]
        new <- sh[[3L]]
        if (is.null(new) || !new %in% names(icon_hex)) next
        styles <- icon_styles[[new]]
        st <- default_fa_style(styles)
        if (!is.null(prefix) && prefix == "far" && "regular" %in% styles) {
            st <- "regular"
        }
        add_row(icon_hex[[new]], old, st, styles, new, icon_label[[new]])
    }
    df <- do.call(rbind, rows)
    if (is.null(df)) stop("No Font Awesome icons parsed")
    df <- df[!duplicated(df$aliases), , drop = FALSE]
    rownames(df) <- NULL
    df
}
