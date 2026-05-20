/**
 * Mouse Stalker - 鼠标跟随特效
 * 来源: hexo-theme-arknights
 * https://github.com/Yue-plus/hexo-theme-arknights
 */

'use strict';

class Cursor {
  constructor() {
    this.now = null;
    this.first = true;
    this.last = 0;
    this.moveIng = false;
    this.fadeIng = false;
    this.nowX = 0;
    this.nowY = 0;
    
    // 需要鼠标悬停效果的元素选择器（完整版）
    this.attention = `a,input,button,textarea,
      .navBtnIcon,
      #post-content img,
      .ex-header,
      .gt-user-inner,
      .wl-sort>li,
      #valine .vicon,#valine .vat,
      .lg-container img,.clickable`;
    
    // 创建 DOM
    const node = document.createElement('div');
    node.id = 'cursor-container';
    node.innerHTML = '<div id="cursor-outer"><div id="cursor-dot"></div></div><div id="cursor-effect"></div>';
    document.body.appendChild(node);
    
    this.outer = node.querySelector('#cursor-outer').style;
    this.outer.top = '-100%';
    this.dot = node.querySelector('#cursor-dot').style;
    this.effecter = node.querySelector('#cursor-effect').style;
    this.effecter.transform = 'translate(-50%, -50%) scale(0)';
    this.effecter.opacity = '1';
    
    // 绑定事件
    window.addEventListener('mousemove', this.reset.bind(this), { passive: true });
    window.addEventListener('click', this.Aeffect.bind(this), { passive: true });
    this.pushHolder();
    
    // 监听 DOM 变化，为新元素添加事件
    const observer = new MutationObserver(this.pushHolder.bind(this));
    observer.observe(document, { childList: true, subtree: true });
  }
  
  // 设置光标位置
  set(X = this.nowX, Y = this.nowY) {
    this.outer.transform = `translate(calc(${X.toFixed(2)}px - 50%), calc(${Y.toFixed(2)}px - 50%))`;
  }
  
  // 平滑移动动画
  move(timestamp) {
    if (this.now !== null) {
      const delX = this.now.x - this.nowX;
      const delY = this.now.y - this.nowY;
      this.nowX += delX * Math.min(0.025 * (timestamp - this.last), 1);
      this.nowY += delY * Math.min(0.025 * (timestamp - this.last), 1);
      this.set();
      this.last = timestamp;
      
      if (Math.abs(delX) > 0.1 || Math.abs(delY) > 0.1) {
        window.requestAnimationFrame(this.move.bind(this));
      } else {
        this.set(this.now.x, this.now.y);
        this.moveIng = false;
      }
    }
  }
  
  // 鼠标移动时重置位置
  reset(mouse) {
    this.outer.top = '0';
    this.outer.left = '0';
    
    if (!this.moveIng) {
      this.moveIng = true;
      window.requestAnimationFrame(this.move.bind(this));
    }
    
    this.now = mouse;
    
    if (this.first) {
      this.first = false;
      this.nowX = this.now.x;
      this.nowY = this.now.y;
      this.set();
    }
  }
  
  // 点击涟漪效果
  Aeffect(mouse) {
    if (this.fadeIng === false) {
      this.fadeIng = true;
      this.effecter.left = String(mouse.x) + 'px';
      this.effecter.top = String(mouse.y) + 'px';
      this.effecter.transition = 'transform .5s cubic-bezier(0.22, 0.61, 0.21, 1), opacity .5s cubic-bezier(0.22, 0.61, 0.21, 1)';
      this.effecter.transform = 'translate(-50%, -50%) scale(1)';
      this.effecter.opacity = '0';
      
      setTimeout(() => {
        this.fadeIng = false;
        this.effecter.transition = '';
        this.effecter.transform = 'translate(-50%, -50%) scale(0)';
        this.effecter.opacity = '1';
      }, 500);
    }
  }
  
  // 鼠标悬停在元素上时（缩小变实心）
  hold() {
    this.outer.height = '24px';
    this.outer.width = '24px';
    this.outer.background = 'var(--theme-cursor-bg)';
  }
  
  // 鼠标离开元素时（恢复）
  relax() {
    this.outer.height = '36px';
    this.outer.width = '36px';
    this.outer.background = 'unset';
  }
  
  // 为可交互元素添加悬停事件
  pushHolder() {
    document.querySelectorAll(this.attention).forEach(item => {
      if (!item.classList.contains('is--active')) {
        item.addEventListener('mouseover', this.hold.bind(this), { passive: true });
        item.addEventListener('mouseout', this.relax.bind(this), { passive: true });
      }
    });
  }
}

// 初始化
new Cursor();
