// 只由 ./blog edit 加载. 本地 file: 页面用普通脚本读取编译状态.
(() => {
  const root = new URL(".", document.currentScript.src);
  const page = decodeURIComponent(location.pathname.slice(root.pathname.length));
  const search = document.querySelector('input[type="search"]');
  const blocks = () => [...document.querySelectorAll("article > *, main > ul > li:not([hidden])")];
  const key = el => el.id || el.getAttribute("aria-label") || el.textContent.trim();
  const saved = history.state?.preview;
  let version = saved?.version;
  let reloading = false;

  // 记录当前段落和它相对视口的位置, 在上方增删内容也能尽量保持原位.
  function reload(next) {
    const elements = blocks();
    const index = scrollY > 0 ? elements.findIndex(el =>
      key(el) && el.getBoundingClientRect().bottom > 0) : -1;
    const anchor = elements[index];
    const preview = {
      version: next, y: scrollY, index,
      key: anchor ? key(anchor) : null,
      top: anchor ? anchor.getBoundingClientRect().top : 0,
      query: search?.value, focused: document.activeElement === search,
      start: search?.selectionStart, end: search?.selectionEnd,
    };
    history.replaceState({ preview }, "");
    history.scrollRestoration = "manual";
    reloading = true;
    location.reload();
  }

  if (saved) {
    window.addEventListener("pageshow", () => {
      if (search) {
        search.value = saved.query;
        search.dispatchEvent(new Event("input"));
        if (saved.focused) {
          search.focus({ preventScroll: true });
          search.setSelectionRange(saved.start, saved.end);
        }
      }
      const elements = blocks();
      const previous = elements[saved.index];
      const anchor = previous && key(previous) === saved.key
        ? previous : elements.find(el => key(el) === saved.key);
      scrollTo(0, anchor ? scrollY + anchor.getBoundingClientRect().top - saved.top : saved.y);
      history.replaceState(null, "");
      history.scrollRestoration = "auto";
    }, { once: true });
  }

  const warning = document.createElement("div");
  warning.setAttribute("role", "alert");
  warning.textContent = "编译失败, 已保留上次预览. 详见终端.";
  warning.style.cssText = `
    position: fixed; bottom: 1rem; left: 50%; transform: translateX(-50%);
    padding: .7rem 1rem; background: #813d2b; color: white; font-size: .9rem;
    width: max-content; max-width: 94vw; z-index: 1000;
  `;

  window.blogPreview = state => {
    if (!state) {
      version ??= "failed";
      if (!warning.isConnected) document.body.append(warning);
      return;
    }
    warning.remove();
    if (!state.pages.includes(page)) {
      reloading = true;
      location.replace(new URL("index.html", root));
    } else if (version && version !== state.version) {
      reload(state.version);
    } else {
      version = state.version;
    }
  };

  function check() {
    const script = document.createElement("script");
    script.src = new URL("state.js?t=" + Date.now(), root);
    script.onload = script.onerror = () => {
      script.remove();
      if (!reloading) setTimeout(check, document.hidden ? 1200 : 300);
    };
    document.head.append(script);
  }
  check();
})();
