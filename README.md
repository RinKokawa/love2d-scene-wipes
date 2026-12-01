# 幕间 · LÖVE Scene Wipes

99 种转场，使用 LÖVE 11.x 在仓库根目录运行 `love .`。上下键浏览，按 G 输入编号并回车直达，空格重播，S 切换慢放，左右键行走。

[查看 01–99 的逐项来源、参考点和实现说明](SOURCES.md)

复用时保留 `wipes.lua` 和 `catalog.lua`。编号 1–9 用 `wipes.draw(id, p, w, h, dir, cx, cy)` 绘制遮罩，在进度 0.5 切换场景。编号 10–99 用 `wipes.compose(id, p, oldCanvas, nextCanvas, dir)` 合成两张等尺寸画布。进度范围 0–1，方向取 1 或 -1。
