#' wrapper layer for visualizing emoji
#'
#'
#' @title geom_emoji
#' @param alias emoji alias
#' @param color color
#' @param size size
#' @param x x position
#' @param y y position
#' @param vjust vertical adjustment
#' @param ... additional parameter for geom_text
#' @return ggplot2 layer
#' @export
#' @author Guangchuang Yu
geom_emoji <- function(alias="rose", color="#67001f", size=120, x=1, y=1, vjust=0.25, ...) {
    ensure_emoji_font()
    geom_emoji_(alias, color, size, x, y, vjust=vjust, ...)

}

#' wrapper layer for visualizing fontawesome
#'
#'
#' @title geom_fontawesome
#' @param alias fontawesome alias
#' @param color color
#' @param size size
#' @param x x position
#' @param y y position
#' @param ... additional parameter for geom_text
#' @param style Font Awesome style, one of 'solid', 'regular' and 'brands';
#'   NULL uses the default style of each icon
#' @return ggplot2 layer
#' @export
#' @author Guangchuang Yu
geom_fontawesome <- function(alias="fa-github", color="#67001f", size=120, x=1, y=1, ..., style = NULL) {
    ensure_fontawesome_fonts()
    family <- fontawesome_family(alias, style = style)
    family[is.na(family)] <- "fa-solid"
    geom_emoji_(alias, color, size, x, y, ..., .fun=fontawesome, family=family)
}

#' @importFrom ggplot2 geom_text
#' @importFrom ggplot2 aes
#' @importFrom rlang sym
geom_emoji_ <- function(alias, color="#67001f", size=120, x=1, y=1, ..., .fun=emoji, family=NULL) {
    if (is.null(family)) {
        ensure_emoji_font()
        family <- default_emoji_family()
    }
    data <- data.frame(x=x, y=y, label=.fun(alias), stringsAsFactors = FALSE)
    family <- rep(family, length.out = nrow(data))
    family[is.na(family)] <- "fa-solid"
    data$family <- family
    geom_text(aes(!!sym("x"), !!sym("y"), label=!!sym("label"),
                  family=!!sym("family")),
              data=data, color=color, size=size, ...)
}
