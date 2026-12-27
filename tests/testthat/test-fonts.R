test_that("bundled fonts are present", {
    expect_true("OpenMoji.ttf" %in% list.emojifonts())
    fa <- list.files(system.file("fonts", package = "emojifont"))
    expect_true(all(c("fa-solid-900.otf", "fa-regular-400.otf",
                      "fa-brands-400.otf") %in% fa))
})

test_that("load.emojifont registers family and preserves working directory", {
    wd <- getwd()
    expect_silent(load.emojifont())
    expect_identical(getwd(), wd)
    expect_true(emojifont:::default_emoji_family() %in% sysfonts::font_families())
    expect_silent(load.emojifont())  # idempotent
})

test_that("load.fontawesome registers all styles", {
    expect_silent(load.fontawesome())
    fams <- sysfonts::font_families()
    expect_true(all(c("fa-solid", "fa-regular", "fa-brands") %in% fams))
})

test_that("emojifont.auto_showtext controls showtext_auto()", {
    old_opt <- getOption("emojifont.auto_showtext", TRUE)
    had_hook <- any(vapply(getHook("plot.new"), inherits, logical(1),
                           "showtext_hook"))
    showtext::showtext_auto(FALSE)
    options(emojifont.auto_showtext = FALSE)
    load.emojifont()
    expect_false(any(vapply(getHook("plot.new"), inherits, logical(1),
                            "showtext_hook")))
    options(emojifont.auto_showtext = TRUE)
    load.emojifont()
    expect_true(any(vapply(getHook("plot.new"), inherits, logical(1),
                           "showtext_hook")))
    options(emojifont.auto_showtext = old_opt)
    showtext::showtext_auto(had_hook)
})
