# emojifont 0.6.0.003

+ make `search_emoji()` and `search_fontawesome()` match patterns literally and fall back to exact matching for short approximate searches
+ `fontawesome_family()` no longer loads fonts or enables `showtext`
+ `sample_emoji()` and `sample_fontawesome()` now respect `replace = FALSE` when size exceeds the pool
+ add tests for `emojifont.auto_showtext`, literal search, offline Font Awesome lookups and sampling
+ remove unused `mapper_()`, old mkdocs site build files and unused vignette assets; exclude `AGENTS.md` from the source tarball
+ require showtext >= 0.9 and update the vignette: RStudio's graphics device has been supported by showtext since version 0.9
+ add option `emojifont.auto_showtext = FALSE` to prevent `showtext` from being enabled globally when loading the package
+ document rendering of colour/composed emoji with ragg and a system colour emoji font (showtext cannot shape flag and ZWJ sequences)
+ document that `emoji()` covers emoji aliases rather than non-emoji dingbats such as U+2717
+ upgrade bundled OpenMoji font to 17.0 (was 16.0) and Font Awesome to 7.3.1 (was 4.7), with solid/regular/brands styles
+ add `fontawesome_family()` to get the font family for Font Awesome icons
+ `geom_fontawesome()` now selects the correct font family per icon and accepts `style`
+ keep legacy `fontawesome-webfont` family name for backward compatibility (now points to the solid style)
+ fix `fontawesome()`, `search_fontawesome()` and `sample_fontawesome()` downloading data on every call; use bundled `sysdata.rda` only
+ vectorize emoji alias lookup and fix `emoji(character(0))` and invalid input handling
+ load fonts lazily in `geom_emoji()` and avoid changing the working directory in `load.emojifont()`
+ add `ignore.case` to `search_emoji()` and `search_fontawesome()`
+ add font versions, sources and licenses under `inst/`; add unit tests

# emojifont 0.6.0

+ switch default emoji font to OpenMoji Black (2026-02-27, Fri)
+ keep backward compatibility: loading EmojiOne/OpenSansEmoji shows message and uses OpenMoji
+ update vignette to use OpenMoji family and related examples
+ add script `inst/scripts/fetch_openmoji_black.R` to download OpenMoji-Black.ttf
+ update `inst/scripts/fetch_fontawesome.R` to match runtime CSS parsing logic
+ add helper `update_sysdata()` to write `fontawesome_data` and `emoji_data` into R/sysdata.rda
+ migrate vignette to Quarto (VignetteBuilder: quarto) (2026-02-26, Thu)
+ add “Emoji in tables” example using `knitr::kable`
+ fix ggplot2 deprecation: replace `aes_()` with `aes()` and use `rlang::sym`
+ add `rlang` to Imports and update NAMESPACE accordingly

# emojifont 0.5.3

+ update docs, now `phylomoji` is documented on <http://yulab-smu.top/treedata-book/chapter8.html#phylomoji>.

# emojifont 0.5.2

+ mv `phylomoji` vignette
  to <https://guangchuangyu.github.io/software/ggtree/vignettes/phylomoji.html>
  (2018-05-23, Wed)

# emojifont 0.5.1

+ upgrade to FontAwesome 4.7 <2017-11-01, Wed>
  + https://github.com/GuangchuangYu/emojifont/pull/11 @ekstroem

# emojifont 0.5.0

+ add phylomoji vignette <2017-03-23, Thu>

# emojifont 0.4.1

+ update emoji alias lookup table to Unicode 9 <2017-02-17, Fri>
+ add EmojiOne font which supports Unicode 9 and use it by default <2017-02-17, Fri>
  + https://github.com/eosrei/emojione-color-font
+ auto load emoji and fontawesome fonts <2017-02-17, Thu>

# emojifont 0.4.0

+ update fontawesome to v4.7.0 <2017-12-15, Wed>
+ geom_emoji & geom_fontawesome <2017-12-15, Wed>

# emojifont 0.3.7

+ add examples and sample_fontawesome function <2016-12-28, Wed>

# emojifont 0.3.6

+ fixed issue of returning long list of NA if emoji not found <2016-12-28, Wed>

# emojifont 0.3.5

+ sample_emoji <2016-10-17, Mon>

# emojifont 0.3.4

+ update vignette <2016-06-28, Tue>

# emojifont 0.3.3

+ update fontawesome lookup table <2016-04-21, Thu>

# emojifont 0.3.2

+ update README and vignette <2016-03-09, Wed>

# emojifont 0.3.0

+ add support of fontawesome <2016-02-26, Fri>

# emojifont 0.2.1

+ fixed R CMD check --as-cran issus <2016-02-25, Thu>

# emojifont 0.2.0

+ add vignette <2016-02-25, Thu>
+ search_emoji and emoji functions

# emojifont 0.1.0

+ list.emojifonts and load.emojifont functions
