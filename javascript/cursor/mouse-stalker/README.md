# Mouse Stalker - 鼠标跟随特效

从 [hexo-theme-arknights](https://github.com/Yue-plus/hexo-theme-arknights) 提取的鼠标跟随特效。

## 效果

- **十字准星光标**：自定义的 6x6 像素十字准星图片作为系统光标
- **外圈跟随**：36px 白色边框圆圈平滑跟随鼠标移动
- **中心白点**：4px 白色实心圆点始终在外圈中心
- **点击涟漪**：点击时 80px 涟漪扩散并消失
- **悬停效果**：悬停在可交互元素上时，外圈缩小到 24px 并变为实心

## 使用方法

### 1. 引入文件

```html
<link rel="stylesheet" href="style.css">
<script src="cursor.js"></script>
```

### 2. CSS 变量

在 `:root` 中自定义颜色和光标：

```css
:root {
  --theme-cursor: #fff;              /* 圆圈边框颜色 */
  --theme-cursor-bg: rgba(255, 255, 255, 0.3);  /* 悬停时背景色 */
  --cursor-data: url('...');         /* 自定义光标图片 */
}
```

### 3. 自定义悬停元素

修改 `cursor.js` 中的 `attention` 选择器：

```javascript
this.attention = `a,input,button,textarea,
  .navBtnIcon,
  #post-content img,
  .ex-header,
  .clickable`;
```

### 4. 添加可点击元素样式

给需要点击效果的元素添加 `.clickable` 类：

```html
<div class="clickable">可点击区域</div>
```

## 文件结构

```
mouse-stalker/
├── index.html    # 演示页面
├── cursor.js     # 核心 JS（纯 JS，无依赖）
├── style.css     # 样式（含 CSS 变量和光标图片）
└── README.md     # 说明文档
```

## 注意事项

- 移动端自动禁用（通过 CSS media query）
- 所有可交互元素（a, button, input, textarea）自动支持悬停效果
- 使用 `requestAnimationFrame` 实现平滑动画
- 使用 MutationObserver 监听 DOM 变化，自动为新元素添加事件

## 来源

- GitHub: https://github.com/Yue-plus/hexo-theme-arknights
- 许可: MIT
