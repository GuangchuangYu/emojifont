test_that("geom_emoji returns a ggplot layer", {
    p <- ggplot2::ggplot() + geom_emoji("rose", size = 20)
    expect_s3_class(p, "ggplot")
    expect_length(p$layers, 1)
    expect_silent(ggplot2::ggplot_build(p))
})

test_that("geom_fontawesome handles mixed styles", {
    p <- ggplot2::ggplot() +
        geom_fontawesome(c("fa-github", "fa-user", "fa-coffee"),
                         x = 1:3, y = 1:3, size = 10)
    expect_s3_class(p, "ggplot")
    b <- ggplot2::ggplot_build(p)
    expect_length(b$data, 1)
})

test_that("geom_fontawesome accepts a style argument", {
    p <- ggplot2::ggplot() +
        geom_fontawesome("fa-user", style = "regular", size = 10)
    expect_s3_class(p, "ggplot")
    expect_silent(ggplot2::ggplot_build(p))
})
