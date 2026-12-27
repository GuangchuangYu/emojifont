# emojifont AGENTS.md

- 运行时代码保留 proto 风格：`efproto` 是行为层，`.ef_state` 环境只保存运行期状态（已注册字体、当前 emoji family）。
- `R/sysdata.rda` 是运行时唯一数据源。不要在 R 源码里用 `<- NULL` 覆盖 `fontawesome_data` / `emoji_data`，也不要在 `fontawesome()`、`search_*()`、`sample_*()` 运行时联网；更新数据走 `make data`（gemoji commit 与 Font Awesome 版本已固定）。
- 字体更新走 `make fonts`：OpenMoji Black 17.0（`inst/emoji_fonts/OpenMoji.ttf`）、Font Awesome Free 7.3.1（`inst/fonts/fa-solid-900.otf`、`fa-regular-400.otf`、`fa-brands-400.otf`）。许可证与来源见 `inst/COPYRIGHTS` 及各目录下的 `*-LICENSE.txt`。
- Font Awesome 7 按 style 分字体：`fontawesome_family()` 返回每个 alias 的 family（`fa-solid` / `fa-regular` / `fa-brands`），`geom_fontawesome()` 通过 `aes(family = ...)` 使用；旧 family 名 `fontawesome-webfont` 仅兼容 solid。
- 验证：`make test`（快速）；发布前 `R CMD build .` 再 `R CMD check --no-manual emojifont_<ver>.tar.gz`，确认 tests 与 vignette 重建均 OK（本机需 quarto CLI）。
- `docs/` 是 GitHub Pages 的发布源（Pages 设置为 master 分支 `/docs`），不要直接删除；旧的 `mkdocs/` 源和 Makefile 的 `site` 目标已移除，站点图片在 `docs/img/`。
