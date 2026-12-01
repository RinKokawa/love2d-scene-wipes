# 幕间 · LÖVE Scene Wipes

十八种像素风转场，适用于 LÖVE 11.x。在仓库根目录运行 `love .`。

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

## 像素、传送环与房门

| 编号 | 效果 | 参考 |
|---|---|---|
| 13 | 像素失焦：像素块逐渐变粗，在最粗时混合两幅画面，再恢复细节。 | [《超级马力欧世界》的马赛克](https://retrocomputing.stackexchange.com/questions/23835/how-did-the-snes-do-the-pixelate-transition-effect) |
| 14 | 金环跃迁：金色圆环向外扩大，环内显示目的地。 | [《索尼克狂欢》的特殊关卡入口](https://strategywiki.org/wiki/Sonic_Mania/Special_Stages)。扩圈动画为本项目设计。 |
| 15 | 推门入景：离场画面作为门板，绕一侧铰链转入纵深，露出下一间房。 | [初代《生化危机》的开门过场](https://residentevil.fandom.com/wiki/Loading_screens_(RE1))。 |

按 A / D / F 播放效果 13–15，按 S 切换慢放。使用与 10–12 相同的双画布接口。

## 遇敌、登台与扫描

| 编号 | 效果 | 游戏参考 |
|---|---|---|
| 16 | 遇敌涡旋。画面中心旋紧并放大，混入新场景后松开。 | [《最终幻想 VII》的战斗涡旋](https://www.squall-leonhart.net/ff-wiki/FF7/Technical/Swirl.html) |
| 17 | 剧场绒幕。带褶皱的红幕从两侧合拢，幕边相接后拉开。 | 取材于[《纸片马力欧 RPG》的战斗舞台](https://www.mariowiki.com/Stage_%28Paper_Mario%3A_The_Thousand-Year_Door%29)，布料运动为本项目设计。 |
| 18 | 面罩扫描。青色扫描带从上向下扫过，扫过的区域显示新房间。 | 从[《密特罗德 Prime》的扫描面罩](https://wiki.metroidprime.run/wiki/Scan_Visor)延伸出的换景设计。 |

按 Z / X / C 分别播放 16–18，按 S 慢放。
