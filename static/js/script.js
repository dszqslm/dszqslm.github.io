window.MathJax = {
  options: {
    enableExplorer: false, enableExplorerHelp: false, enableMenu: false,
    menuOptions: { settings: { enrich: false, speech: false, braille: false } }
  }, output: { mathmlSpacing: true }
};

{
  const rt = document.documentElement;
  const sys = window.matchMedia('(prefers-color-scheme: dark)');
  try {
    const cur = localStorage.getItem('theme');
    if (cur === 'light' || cur === 'dark') {
      rt.dataset.theme = cur;
    }
  } catch {}
  const is = () => (rt.dataset.theme ?? (sys.matches ? 'dark' : 'light')) === 'dark';
  document.addEventListener(
    'DOMContentLoaded', () => {
      const btn = document.getElementById('theme-toggle');
      const sync = () => btn.setAttribute('aria-pressed', String(is()));
      btn.addEventListener(
        'click', () => {
          rt.dataset.theme = is() ? 'light' : 'dark';
          try {
            localStorage.setItem('theme', rt.dataset.theme);
          } catch {}
          sync();
        }
      );
      sys.addEventListener('change', sync);
      sync();
    }
  );
  function show() {
    if (!/^#category-\d+$/.test(window.location.hash)) {
      return;
    }
    const tgt = document.getElementById(window.location.hash.slice(1));
    if (!tgt?.matches('.category-tree details.category')) {
      return;
    }
    let cat = tgt;
    while (cat) {
      cat.open = true;
      cat = cat.parentElement.closest('details.category');
    }
    tgt.scrollIntoView();
  }
  document.addEventListener('DOMContentLoaded', show);
  window.addEventListener('hashchange', show);
}

document.addEventListener(
  'DOMContentLoaded', () => {
    if (!navigator.clipboard?.writeText) {
      return;
    }
    for (const blk of document.querySelectorAll('.post-body .code-block')) {
      const code = blk.querySelector('pre > code');
      const btn = blk.querySelector('.code-copy');
      const icon = btn.querySelector('i');
      const st = btn.querySelector('.code-copy-status');
      let tm;
      btn.hidden = false;
      btn.addEventListener(
        'click', async () => {
          try {
            await navigator.clipboard.writeText(code.textContent);
            icon.className = 'fa-solid fa-check';
            st.textContent = 'Code copied';
          } catch {
            icon.className = 'fa-solid fa-xmark';
            st.textContent = 'Copy failed';
          }
          clearTimeout(tm);
          tm = setTimeout(
            () => {
              icon.className = 'fa-regular fa-clipboard';
              st.textContent = '';
            }, 2000
          );
        }
      );
    }
  }
);
