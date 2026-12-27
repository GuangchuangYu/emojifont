test_that("fontawesome() maps Font Awesome 7 aliases", {
    expect_identical(fontawesome("fa-github"), "\uf09b")
    expect_identical(fontawesome("github"), "\uf09b")
    expect_identical(fontawesome("fa-brands fa-github"), "\uf09b")
    expect_identical(fontawesome("fa-x-twitter"), "\ue61b")
    ## legacy (Font Awesome 4) name resolved via shims
    expect_identical(fontawesome("fa-envelope-o"), "\uf0e0")
})

test_that("fontawesome() handles empty and invalid input", {
    expect_identical(fontawesome(character(0)), character(0))
    expect_message(res <- fontawesome("not-a-real-icon"), "Invalid")
    expect_true(is.na(res))
})

test_that("fontawesome_family() picks styles", {
    expect_identical(fontawesome_family("fa-github"), "fa-brands")
    expect_identical(fontawesome_family("fa-user"), "fa-solid")
    expect_identical(fontawesome_family("fa-user", style = "regular"), "fa-regular")
    expect_identical(fontawesome_family("fa-regular fa-user"), "fa-regular")
    expect_message(fam <- fontawesome_family("fa-github", style = "regular"),
                   "not available")
    expect_identical(fam, "fa-brands")
})

test_that("fontawesome_family() does not enable showtext", {
    had_hook <- any(vapply(getHook("plot.new"), inherits, logical(1),
                           "showtext_hook"))
    showtext::showtext_auto(FALSE)
    expect_identical(fontawesome_family("fa-user"), "fa-solid")
    expect_false(any(vapply(getHook("plot.new"), inherits, logical(1),
                            "showtext_hook")))
    showtext::showtext_auto(had_hook)
})

test_that("search_fontawesome works", {
    expect_true("fa-github" %in% search_fontawesome("github"))
    expect_true(length(search_fontawesome("coffee")) > 0)
})

test_that("fontawesome lookups do not use the network", {
    net_error <- function(...) stop("network access attempted")
    expect_silent(testthat::with_mocked_bindings(
        testthat::with_mocked_bindings({
            expect_identical(fontawesome("fa-github"), "\uf09b")
            expect_true("fa-github" %in% search_fontawesome("github"))
            expect_length(sample_fontawesome(3), 3)
        }, .package = "base", readLines = net_error),
        .package = "utils", download.file = net_error
    ))
})

test_that("sample_fontawesome respects replace", {
    expect_length(sample_fontawesome(3), 3)
    expect_error(sample_fontawesome(10000), "larger than")
    expect_length(sample_fontawesome(10000, replace = TRUE), 10000)
})
