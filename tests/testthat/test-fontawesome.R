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

test_that("search_fontawesome works", {
    expect_true("fa-github" %in% search_fontawesome("github"))
    expect_true(length(search_fontawesome("coffee")) > 0)
})
