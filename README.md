# 幕间 · LÖVE Scene Wipes

十二种像素风转场，适用于 LÖVE 11.x。在仓库根目录运行 `love .`。

按 `1` 至 `9` 选择斜切、聚焦、山脊、风雪、菱格、合幕、螺旋棋盘、熔落或颗粒溶解。空格重播，`S` 切换四分之一速，左右方向键移动。

将 `wipes.lua` 复制到自己的项目，在场景画完后调用 `wipes.draw(effect, progress, width, height, direction, focusX, focusY)`。坐标使用画布像素，方向取 `1` 或 `-1`。在进度 `0.5` 时切换场景与焦点，并绘制一次全遮挡帧。

## 游戏参考

| 效果 | 运动方式与参考 |
|---|---|
| 7 · 螺旋棋盘 | 方块沿矩形边缘逐圈闭合，换景后从中心向外揭开。参考 [《宝可梦 红／蓝》的战斗转场](https://github.com/pret/pokered/blob/master/engine/battle/battle_transitions.asm)。 |
| 8 · 熔落 | 遮罩分成窄列，相邻列错时加速下落。借鉴 [《DOOM》的 screen melt](https://github.com/id-Software/DOOM/blob/master/linuxdoom-1.10/f_wipe.c) 的下落节奏，本演示绘制黑幕轮廓。 |
| 9 · 颗粒溶解 | 固定种子决定每一块的显隐顺序，慢放时颗粒位置稳定。参考 [《Wolfenstein 3D》的 FizzleFade](https://fabiensanglard.net/fizzlefade/)，颗粒放大为 4 × 4 像素。 |

## 双场景转场

同时绘制离开和抵达的房间（含角色）。相邻卷屏让两间房沿行进方向首尾相接，参考[初代塞尔达的区域卷屏](https://www.zeldadungeon.net/wiki/Screen_Scroll)。画面熔落把旧画面切成窄列，向下滑出并露出新房间，参考 [DOOM screen melt](https://github.com/id-Software/DOOM/blob/master/linuxdoom-1.10/f_wipe.c)。交错抽页则把旧画面分成横条，相邻横条向相反方向移出。

按 Q / W / E 播放效果 10–12。复用时将离场与入场截图传给 `wipes.compose(effect, progress, oldCanvas, newCanvas, direction)`，两张画布尺寸相同，进度从 0 到 1。
