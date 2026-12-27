test_that("emoji() converts aliases to unicode", {
    expect_identical(emoji("cow"), "\U0001F42E")
    expect_identical(emoji(c("cow", "camel")), c("\U0001F42E", "\U0001F42B"))
    expect_identical(emoji("\U0001F339"), "\U0001F339")
})

test_that("emoji() handles empty and invalid input", {
    expect_identical(emoji(character(0)), character(0))
    expect_message(res <- emoji("not_a_real_alias"), "Invalid")
    expect_true(is.na(res))
    expect_silent(res <- emoji(NA_character_))
    expect_true(is.na(res))
})

test_that("emoji lookup is vectorized", {
    aliases <- rep(c("cow", "camel", "dolphin"), 50)
    expect_length(emoji(aliases), length(aliases))
    expect_identical(emoji(aliases),
                     rep(emoji(c("cow", "camel", "dolphin")), 50))
})

test_that("search_emoji matches aliases, tags and descriptions", {
    expect_true("smile" %in% search_emoji("smile"))
    expect_true(length(search_emoji("happy", type = "tags")) > 0)
    expect_true(length(search_emoji("grinning", type = "description")) > 0)
    expect_identical(search_emoji("SMILE", ignore.case = TRUE),
                     search_emoji("smile"))
})

test_that("search handles literal special characters and short patterns", {
    expect_identical(search_emoji("["), character(0))
    expect_identical(search_emoji("("), character(0))
    expect_identical(search_emoji("["), search_emoji("[", approximate = TRUE))
    expect_identical(search_emoji("a"), search_emoji("a", approximate = TRUE))
})

test_that("sample_emoji returns valid aliases", {
    set.seed(1)
    x <- sample_emoji(3)
    expect_length(x, 3)
    expect_false(anyNA(emoji(x)))
    expect_error(sample_emoji(5000), "larger than")
    expect_length(sample_emoji(5000, replace = TRUE), 5000)
})
