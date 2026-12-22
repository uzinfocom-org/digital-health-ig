(function () {
  var hub = document.getElementById('dhp-hub');
  var explorer = document.getElementById('dhp-explorer');
  if (!hub || !explorer) return;
  var core = hub.querySelector('a.core');
  var orbit = hub.querySelector('.dhp-orbit');
  var inner = explorer.querySelector('.inner');
  var detail = explorer.querySelector('.dhp-detail');
  var chips = Array.prototype.slice.call(explorer.querySelectorAll('.dhp-comp'));
  var reduce = window.matchMedia('(prefers-reduced-motion: reduce)');
  var narrow = window.matchMedia('(max-width: 860px)');
  var dots = [];

  chips.forEach(function (chip, i) {
    var group = chip.closest('.dhp-group');
    var color = getComputedStyle(group).getPropertyValue('--c');
    var d = document.createElement('i');
    d.style.setProperty('--c', color);
    d.style.setProperty('--a', (i * 360 / chips.length) + 'deg');
    d.style.setProperty('--d', (i * 45) + 'ms');
    orbit.appendChild(d);
    dots.push(d);
    var show = function () { if (!narrow.matches) select(chip, group); };
    chip.addEventListener('mouseenter', show);
    chip.addEventListener('focus', show);
  });

  function select(chip, group) {
    chips.forEach(function (x) { x.setAttribute('aria-current', x === chip ? 'true' : 'false'); });
    detail.style.setProperty('--c', getComputedStyle(group).getPropertyValue('--c'));
    var grp = document.createElement('span'); grp.className = 'grp'; grp.textContent = group.querySelector('.gname').textContent;
    var nm = document.createElement('p'); nm.className = 'nm'; nm.textContent = chip.dataset.name;
    var ln = document.createElement('p'); ln.className = 'ln'; ln.textContent = chip.dataset.line || explorer.dataset.pending;
    var a = document.createElement('a'); a.className = 'more'; a.href = chip.getAttribute('href'); a.textContent = explorer.dataset.more;
    detail.replaceChildren(grp, nm, ln, a);
  }

  function fly() {
    var sx = window.scrollX, sy = window.scrollY;
    dots.forEach(function (d, k) {
      var from = d.getBoundingClientRect(), to = chips[k].getBoundingClientRect();
      var f = document.createElement('span');
      f.className = 'dhp-fly';
      f.style.background = getComputedStyle(d).backgroundColor;
      f.style.left = (from.left + sx) + 'px';
      f.style.top = (from.top + sy) + 'px';
      f.style.transitionDelay = (k * 28) + 'ms';
      document.body.appendChild(f);
      var dx = (to.left + 9) - from.left, dy = (to.top + to.height / 2 - 5.5) - from.top;
      requestAnimationFrame(function () { requestAnimationFrame(function () { f.style.transform = 'translate(' + dx + 'px,' + dy + 'px)'; }); });
      var done = function () { f.remove(); chips[k].classList.add('in'); };
      f.addEventListener('transitionend', done, { once: true });
      setTimeout(function () { if (f.isConnected) done(); }, 1600);
    });
  }

  function setOpen(open) {
    core.setAttribute('aria-expanded', open ? 'true' : 'false');
    explorer.classList.toggle('open', open);
    inner.toggleAttribute('inert', !open);
    hub.classList.toggle('sent', open);
    if (open) {
      if (reduce.matches) chips.forEach(function (c) { c.classList.add('in'); });
      else fly();
      var top = explorer.getBoundingClientRect().top + window.scrollY - 90;
      if (top > window.scrollY + 120) window.scrollTo({ top: top, behavior: reduce.matches ? 'auto' : 'smooth' });
    } else {
      chips.forEach(function (c) { c.classList.remove('in'); });
      core.focus();
    }
  }

  core.setAttribute('role', 'button');
  core.setAttribute('aria-expanded', 'false');
  core.setAttribute('aria-controls', 'dhp-explorer');
  inner.setAttribute('inert', '');
  core.addEventListener('click', function (e) { e.preventDefault(); setOpen(core.getAttribute('aria-expanded') !== 'true'); });
  core.addEventListener('keydown', function (e) { if (e.key === ' ') { e.preventDefault(); core.click(); } });
  explorer.querySelector('.dhp-close').addEventListener('click', function () { setOpen(false); });
  explorer.addEventListener('keydown', function (e) { if (e.key === 'Escape') setOpen(false); });

  if (reduce.matches || !('IntersectionObserver' in window)) { hub.classList.add('seen'); return; }
  var io = new IntersectionObserver(function (es) {
    if (es[0].isIntersecting) { hub.classList.add('seen'); io.disconnect(); }
  }, { threshold: 0.6 });
  io.observe(hub);
})();
