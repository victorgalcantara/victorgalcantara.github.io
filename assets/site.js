/* Navigation only. All content remains readable without JavaScript. */
(() => {
  const menuButton = document.getElementById('menu-toggle');
  const panel = document.getElementById('menu-panel');
  const socialButton = document.getElementById('social-toggle');
  const socials = document.getElementById('social-links');
  const setMenu = (open, focus = false) => {
    panel.hidden = !open;
    menuButton.setAttribute('aria-expanded', String(open));
    if (open && focus) panel.querySelector('a').focus();
  };
  menuButton.addEventListener('click', () => setMenu(panel.hidden));
  menuButton.addEventListener('keydown', e => {
    if (e.key === 'ArrowDown') { e.preventDefault(); setMenu(true, true); }
  });
  socialButton.addEventListener('click', () => {
    socials.hidden = !socials.hidden;
    socialButton.setAttribute('aria-expanded', String(!socials.hidden));
  });
  panel.addEventListener('click', e => {
    const anchor = e.target.closest('a');
    if (!anchor) return;
    setMenu(false);
    const target = document.querySelector(anchor.getAttribute('href'));
    target.setAttribute('tabindex', '-1');
    target.focus({preventScroll:true});
  });
  document.addEventListener('keydown', e => {
    if (e.key === 'Escape' && !panel.hidden) { setMenu(false); menuButton.focus(); }
  });
  document.addEventListener('click', e => {
    if (!panel.contains(e.target) && !menuButton.contains(e.target)) setMenu(false);
  });
  // Keep the current section when switching languages.
  document.querySelectorAll('.languages a').forEach(a => {
    a.addEventListener('click', () => {
      const sections = [...document.querySelectorAll('main>section')];
      const current = sections.filter(s => s.getBoundingClientRect().top < 180).at(-1);
      if (current) a.href = a.href.split('#')[0] + '#' + current.id;
    });
  });
})();
