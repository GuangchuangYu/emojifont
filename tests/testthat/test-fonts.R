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
