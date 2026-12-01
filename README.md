# 幕间 · LÖVE Scene Wipes

六种像素风转场，适用于 LÖVE 11.x。在仓库根目录运行 `love .`。

按 `1` 至 `6` 选择斜切、聚焦、山脊、风雪、菱格或合幕。空格重播，`S` 切换四分之一速，左右方向键移动。

将 `wipes.lua` 复制到自己的项目，在场景画完后调用 `wipes.draw(effect, progress, width, height, direction, focusX, focusY)`。坐标使用画布像素，方向取 `1` 或 `-1`。在进度 `0.5` 时切换场景与焦点，并绘制一次全遮挡帧。
