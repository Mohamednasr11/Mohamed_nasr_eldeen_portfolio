// Self-heal: an old Flutter service worker can keep serving the previous app from
// cache, and a missing motion library can leave every revealed section invisible.
// Both are cleared here before anything else runs.
(function heal() {
  try {
    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.getRegistrations()
        .then(function (regs) { regs.forEach(function (r) { r.unregister(); }); })
        .catch(function () {});
    }
    if (window.caches && typeof caches.keys === 'function') {
      caches.keys().then(function (keys) { keys.forEach(function (k) { caches.delete(k); }); }).catch(function () {});
    }
  } catch (e) {}
  window.revealAll = function () {
    document.querySelectorAll('[data-rv]').forEach(function (el) {
      el.style.opacity = '1';
      el.style.transform = 'none';
    });
    document.documentElement.setAttribute('data-revealed', '1');
  };
  setTimeout(function () {
    if (!document.documentElement.hasAttribute('data-revealed')) window.revealAll();
  }, 2600);
})();

// Motion, modules and the 3D layer stack.
const doc = document.documentElement;
const reduce = matchMedia('(prefers-reduced-motion: reduce)').matches;
const hasGsap = () => typeof window.gsap !== 'undefined';

/* ---------- loading screen ----------
   Counts real readiness, never a fixed timer: each gate is something that must
   actually be finished before 100 shows. Every gate settles on failure too, and
   there are two backstops (a hard cap here, an inline timer in the page) so a
   broken asset can never leave the overlay covering the site. */
function startLoader() {
  const el = document.getElementById('loader');
  if (!el) return Promise.resolve();
  const num = el.querySelector('[data-lnum]');
  const rule = el.querySelector('[data-lrule]');

  const paint = (v) => {
    const p = Math.max(0, Math.min(100, Math.round(v)));
    if (num) num.textContent = String(p);
    if (rule) rule.style.transform = `scaleX(${(p / 100).toFixed(4)})`;
    el.setAttribute('aria-valuenow', String(p));
  };
  paint(0);

  const tasks = [];
  const add = (weight, promise) => {
    const t = { weight, ok: false };
    tasks.push(t);
    Promise.resolve(promise).then(
      () => { t.ok = true; },
      () => { t.ok = true; }
    );
  };

  add(14, new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))));
  add(18, document.fonts && document.fonts.ready ? document.fonts.ready : Promise.resolve());

  const photo = document.querySelector('.plate-photo');
  add(24, photo && photo.decode ? photo.decode().catch(() => {}) : Promise.resolve());

  add(24, new Promise((r) => {
    let n = 0;
    const tick = () => {
      if (window.__paintStack && n > 2) return r();
      if ((n += 1) > 180) return r();
      requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  }));

  add(20, new Promise((r) => {
    if (document.readyState === 'complete') r();
    else addEventListener('load', r, { once: true });
  }));

  const total = tasks.reduce((a, t) => a + t.weight, 0) || 1;
  const started = performance.now();
  const MIN = reduce ? 0 : 1000;
  const HARD = 4200;

  return new Promise((resolve) => {
    let shown = 0;
    let closed = false;
    const finish = () => {
      if (closed) return;
      closed = true;
      paint(100);
      el.classList.add('is-done');
      setTimeout(() => { el.remove(); resolve(); }, 460);
    };
    const frame = () => {
      const elapsed = performance.now() - started;
      if (elapsed > HARD) return finish();
      const earned = (tasks.reduce((a, t) => a + (t.ok ? t.weight : 0), 0) / total) * 100;
      if (earned >= 100 && elapsed >= MIN) return finish();
      // the number never runs ahead of what is actually ready, and it also paces
      // itself so a fast local load still reads as a count rather than a flash
      const pace = MIN ? Math.min(100, (elapsed / MIN) * 100) : 100;
      const target = Math.min(99, earned, pace);
      shown += (target - shown) * 0.12;
      paint(shown);
      requestAnimationFrame(frame);
    };
    requestAnimationFrame(frame);
  });
}

const loaderDone = startLoader();

/* ---------- hero + reveals ---------- */
function motion() {
  const gsap = window.gsap;
  gsap.registerPlugin(window.ScrollTrigger);

  const paths = [...document.querySelectorAll('.plate-edges--full path')];

  paths.forEach((p) => {
    const len = Math.ceil(p.getTotalLength());
    p.style.setProperty('--len', len);
  });

  gsap.set('.hero-name .line > span', { yPercent: 112 });
  const tl = gsap.timeline({ defaults: { ease: 'power3.out' } });
  tl.to('.hero-name .line > span', { yPercent: 0, duration: 1.15, stagger: 0.1, ease: 'expo.out' }, 0)
    .from('.hero-meta', { opacity: 0, y: 12, duration: 0.7 }, 0.1)
    .from('.hero-role', { opacity: 0, y: 12, duration: 0.7 }, 0.45)
    .from('.hero-intro', { opacity: 0, y: 14, duration: 0.8 }, 0.55)
    .from('.hero-cta', { opacity: 0, y: 14, duration: 0.8 }, 0.65)
    .from('.hero-stack', { opacity: 0, y: 14, duration: 0.8 }, 0.75)
    .fromTo(paths, { strokeDashoffset: (i, t) => t.getTotalLength() },
      { strokeDashoffset: 0, duration: 1.5, stagger: 0.07, ease: 'power1.inOut' }, 0.15)
    .to('.plate-photo', { opacity: 1, duration: 1.1, ease: 'power2.inOut' }, 0.85)
    .to('.plate-edges--full', { opacity: 0, duration: 0.9, ease: 'power2.inOut' }, 1.15)

    .from('.plate-callout', { opacity: 0, y: -8, duration: 0.7 }, 1.5)
    .from('.plate-frame i', { opacity: 0, scale: 0.4, duration: 0.5, stagger: 0.06, ease: 'power2.out' }, 1.4)
    .from('.titlebar-cell', { opacity: 0, y: 14, duration: 0.7, stagger: 0.06 }, 1.1)
    .from('.scroll-cue', { opacity: 0, duration: 0.6 }, 1.6);


  gsap.utils.toArray('[data-rv]').forEach((el) => {
    gsap.to(el, {
      opacity: 1, y: 0, duration: 0.85, ease: 'power2.out',
      scrollTrigger: { trigger: el, start: 'top 90%', once: true },
    });
  });

  // section rules + heads
  document.querySelectorAll('.sec-head').forEach((h) => {
    ScrollTrigger.create({ trigger: h, start: 'top 88%', once: true, onEnter: () => h.classList.add('is-in') });
  });

  // progress bar
  const bar = document.getElementById('barProgress');
  const setBar = () => {
    const max = document.documentElement.scrollHeight - innerHeight;
    bar.style.width = `${max > 0 ? Math.min(100, (scrollY / max) * 100) : 0}%`;
  };
  addEventListener('scroll', setBar, { passive: true });
  setBar();

  // active nav
  const links = [...document.querySelectorAll('.nav--pill .nav-link')].filter((a) => a.hash);
  const map = new Map(links.map((a) => [a.hash.slice(1), a]));
  const obs = new IntersectionObserver((entries) => {
    entries.forEach((e) => {
      if (!e.isIntersecting) return;
      links.forEach((l) => l.classList.remove('is-active'));
      const id = e.target.id;
      const hit = map.get(id) || (id === 'presentation' ? map.get('presentation') : null);
      if (hit) hit.classList.add('is-active');
    });
  }, { rootMargin: '-45% 0px -50% 0px' });
  ['presentation', 'domain', 'data', 'modules', 'journey', 'education', 'writing', 'contact'].forEach((id) => {
    const s = document.getElementById(id);
    if (s) obs.observe(s);
  });
  // nothing is "current" while the hero owns the viewport
  const aboutLink = map.get('top');
  addEventListener('scroll', () => {
    if (scrollY < innerHeight * 0.55) {
      links.forEach((l) => l.classList.remove('is-active'));
      if (aboutLink) aboutLink.classList.add('is-active');
    }
  }, { passive: true });
  if (aboutLink) aboutLink.classList.add('is-active');
}

/* ---------- fit the hero name to its column ---------- */
function fitName() {
  const h = document.querySelector('.hero-name');
  if (!h) return;
  const lines = [...h.querySelectorAll('.line > span')];
  h.style.fontSize = '';
  const box = h.clientWidth;
  let size = parseFloat(getComputedStyle(h).fontSize);
  let guard = 0;
  while (lines.some((l) => l.scrollWidth > box + 1) && size > 22 && guard++ < 240) {
    size -= 1;
    h.style.fontSize = `${size}px`;
  }
}

/* ---------- keep long unbroken strings on one line ---------- */
function fitText() {
  document.querySelectorAll('.mail-row').forEach((row) => {
    const el = row.querySelector('.mail-addr');
    if (!el) return;
    el.style.fontSize = '';
    const avail = row.clientWidth - (row.querySelector('.arr')?.offsetWidth || 0) - 14 - 6;
    let size = parseFloat(getComputedStyle(el).fontSize);
    let guard = 0;
    while (el.scrollWidth > avail && size > 11 && guard++ < 400) {
      size -= 0.5;
      el.style.fontSize = `${size}px`;
    }
    if (el.scrollWidth > avail) el.style.fontSize = `${Math.max(11, size * (avail / el.scrollWidth))}px`;
  });
}

/* ---------- modules ---------- */
function modules() {
  const list = document.querySelectorAll('.module');
  list.forEach((mod) => {
    const btn = mod.querySelector('.module-head');
    const panel = mod.querySelector('.module-panel');
    if (!btn || !panel) return;
    const parts = mod.querySelectorAll('.part');
    btn.addEventListener('click', () => {
      const open = mod.classList.toggle('is-open');
      btn.setAttribute('aria-expanded', String(open));
      if (open) {
        panel.removeAttribute('inert');
        tick('open');
        if (hasGsap() && !reduce) {
          window.gsap.fromTo(parts, { opacity: 0, y: 12 }, { opacity: 1, y: 0, duration: 0.5, stagger: 0.045, delay: 0.15, ease: 'power2.out' });
        } else {
          parts.forEach((p) => (p.style.opacity = 1));
        }
      } else {
        panel.setAttribute('inert', '');
      }
    });
  });
}

/* ---------- module walkthrough ---------- */
function walkthroughs() {
  document.querySelectorAll('[data-walk]').forEach((w) => {
    const imgs = [...w.querySelectorAll('.walk-img')];
    const dots = [...w.querySelectorAll('.walk-dot')];
    const beat = w.querySelector('[data-beat-out]');
    const count = w.querySelector('[data-count]');
    const total = imgs.length;
    let i = 0;
    const show = (n) => {
      tick('step');
      i = (n + total) % total;
      imgs.forEach((img, k) => img.classList.toggle('is-on', k === i));
      dots.forEach((d, k) => d.setAttribute('aria-current', String(k === i)));
      if (count) count.textContent = `${String(i + 1).padStart(2, '0')} / ${String(total).padStart(2, '0')}`;
      if (beat && dots[i]?.dataset.beat) beat.textContent = dots[i].dataset.beat;
    };
    dots.forEach((d) => d.addEventListener('click', () => show(+d.dataset.step)));
    w.querySelector('[data-prev]')?.addEventListener('click', () => show(i - 1));
    w.querySelector('[data-next]')?.addEventListener('click', () => show(i + 1));
    w.addEventListener('keydown', (e) => {
      if (e.key === 'ArrowRight') { show(i + 1); e.preventDefault(); }
      if (e.key === 'ArrowLeft') { show(i - 1); e.preventDefault(); }
    });
  });
}

/* ---------- reticle ---------- */
function reticle() {
  if (!matchMedia('(hover: hover) and (pointer: fine)').matches) return;
  const r = document.querySelector('.reticle');
  if (!r) return;
  let x = 0, y = 0, cx = 0, cy = 0;
  addEventListener('mousemove', (e) => { x = e.clientX; y = e.clientY; }, { passive: true });
  const tick = () => {
    cx += (x - cx) * 0.18; cy += (y - cy) * 0.18;
    r.style.transform = `translate(${cx}px,${cy}px) translate(-50%,-50%)`;
    requestAnimationFrame(tick);
  };
  requestAnimationFrame(tick);
  document.querySelectorAll('a,button,.module-head').forEach((el) => {
    el.addEventListener('mouseenter', () => r.classList.add('is-hot'));
    el.addEventListener('mouseleave', () => r.classList.remove('is-hot'));
  });
}

/* ---------- 3D layer stack ---------- */
async function stack3d() {
  const host = document.getElementById('stack3d');
  if (!host) return;
  let THREE;
  try { THREE = await import('./vendor/three.module.min.js'); } catch { return; }

  const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true, powerPreference: 'low-power', preserveDrawingBuffer: true });
  renderer.setPixelRatio(Math.min(devicePixelRatio || 1, 1.6));
  host.appendChild(renderer.domElement);

  const scene = new THREE.Scene();
  const camera = new THREE.PerspectiveCamera(34, 1, 0.1, 100);
  camera.position.set(0, 1.7, 8.9);
  camera.lookAt(0, 0, 0);

  const group = new THREE.Group();
  group.rotation.set(-0.42, -0.62, 0);
  scene.add(group);

  const cssVar = (n, fb) => getComputedStyle(document.documentElement).getPropertyValue(n).trim() || fb;
  const stackMats = [];
  const paintStack = () => {
    const cols = [cssVar('--stack-1', '#E5262C'), cssVar('--stack-2', '#B01D22'), cssVar('--stack-3', '#7C161B')];
    stackMats.forEach((m) => { if (m.userData.slab != null) m.color.set(cols[m.userData.slab]); });
    if (stackMats[3]) stackMats[3].color.set(cols[0]);
  };
  const slabs = [
    { y: 1.05, w: 4.3, d: 2.55, c: '#E5262C', o: 0.95 },
    { y: 0, w: 3.85, d: 2.25, c: '#B01D22', o: 0.72 },
    { y: -1.05, w: 3.4, d: 1.95, c: '#7C161B', o: 0.6 },
  ];
  const cornerPts = [];
  slabs.forEach((s, i) => {
    const geo = new THREE.BoxGeometry(s.w, 0.045, s.d);
    const edgeMat = new THREE.LineBasicMaterial({ color: s.c, transparent: true, opacity: s.o });
    edgeMat.userData.slab = i;
    stackMats.push(edgeMat);
    const edges = new THREE.LineSegments(new THREE.EdgesGeometry(geo), edgeMat);
    edges.position.y = s.y;
    group.add(edges);
    // inner grid lines on the top face
    const grid = new THREE.Group();
    const mat = new THREE.LineBasicMaterial({ color: s.c, transparent: true, opacity: 0.16 });
    mat.userData.slab = i;
    stackMats.push(mat);
    for (let k = 1; k < 4; k++) {
      const g = new THREE.BufferGeometry().setFromPoints([
        new THREE.Vector3(-s.w / 2, 0, -s.d / 2 + (s.d * k) / 4),
        new THREE.Vector3(s.w / 2, 0, -s.d / 2 + (s.d * k) / 4),
      ]);
      grid.add(new THREE.Line(g, mat));
    }
    for (let k = 1; k < 4; k++) {
      const g = new THREE.BufferGeometry().setFromPoints([
        new THREE.Vector3(-s.w / 2 + (s.w * k) / 4, 0, -s.d / 2),
        new THREE.Vector3(-s.w / 2 + (s.w * k) / 4, 0, s.d / 2),
      ]);
      grid.add(new THREE.Line(g, mat));
    }
    grid.position.y = s.y + 0.03;
    group.add(grid);
    cornerPts.push(s);
  });

  // connectors between slab corners
  const connMat = new THREE.LineBasicMaterial({ color: '#E5262C', transparent: true, opacity: 0.22 });
  stackMats.push(connMat);
  for (let i = 0; i < slabs.length - 1; i++) {
    const a = slabs[i], b = slabs[i + 1];
    [[-1, -1], [1, -1], [1, 1], [-1, 1]].forEach(([sx, sz]) => {
      const g = new THREE.BufferGeometry().setFromPoints([
        new THREE.Vector3((sx * a.w) / 2, a.y, (sz * a.d) / 2),
        new THREE.Vector3((sx * b.w) / 2, b.y, (sz * b.d) / 2),
      ]);
      group.add(new THREE.Line(g, connMat));
    });
  }

  window.__paintStack = paintStack;
  const resize = () => {
    const w = host.clientWidth || 1, h = host.clientHeight || 1;
    renderer.setSize(w, h, false);
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
  };
  resize();
  addEventListener('resize', resize);

  let drag = false, px = 0, py = 0, targetY = group.rotation.y, targetX = group.rotation.x, idle = 0;
  if (!reduce) {
    host.addEventListener('pointerdown', (e) => { drag = true; px = e.clientX; py = e.clientY; host.setPointerCapture(e.pointerId); });
    host.addEventListener('pointerup', (e) => { drag = false; idle = 0; try { host.releasePointerCapture(e.pointerId); } catch {} });
    host.addEventListener('pointermove', (e) => {
      if (!drag) return;
      targetY += (e.clientX - px) * 0.008;
      targetX = Math.max(-1.1, Math.min(0.25, targetX + (e.clientY - py) * 0.006));
      px = e.clientX; py = e.clientY;
    });
  }

  let visible = false;
  new IntersectionObserver((es) => { visible = es[0].isIntersecting; }, { rootMargin: '120px' }).observe(host);

  const render = () => {
    if (!reduce) {
      if (!drag) { idle += 1; targetY += idle > 90 ? 0.0022 : 0; }
      group.rotation.y += (targetY - group.rotation.y) * 0.08;
      group.rotation.x += (targetX - group.rotation.x) * 0.08;
    }
    renderer.render(scene, camera);
  };

  // a static copy of the last frame, so a screenshot or a paused tab still shows the stack
  window.__freeze3d = () => {
    try {
      render();
      const img = new Image();
      img.src = renderer.domElement.toDataURL('image/png');
      img.alt = '';
      img.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;object-fit:contain';
      host.appendChild(img);
      renderer.domElement.style.visibility = 'hidden';
    } catch (e) {}
  };

  if (reduce) { render(); return; }
  const loop = () => {
    requestAnimationFrame(loop);
    if (!visible || document.hidden) return;
    render();
  };
  requestAnimationFrame(loop);
}

/* ---------- boot ---------- */
/* ---------- running-app panels ----------
   The phone stays put and the screens advance themselves, so a visitor watches the
   app being used rather than a gallery. Any click or key press takes over. */
function appDemos() {
  document.querySelectorAll('[data-app-demo]').forEach((demo) => {
    const device = demo.querySelector('[data-app-device]');
    const shots = Array.from(demo.querySelectorAll('.app-shot'));
    const beats = Array.from(demo.querySelectorAll('.app-beat'));
    const prog = demo.querySelector('[data-app-prog]');
    const count = demo.querySelector('[data-app-i]');
    if (!device || shots.length < 2) return;

    let i = 0;
    let timer = null;
    let hovered = false;
    let visible = true;

    const paint = () => {
      shots.forEach((s, n) => s.classList.toggle('is-on', n === i));
      beats.forEach((b, n) => b.classList.toggle('is-on', n === i));
      if (prog) prog.style.width = ((i + 1) / shots.length) * 100 + '%';
      if (count) count.textContent = String(i + 1).padStart(2, '0');
    };
    const next = (d) => { i = (i + (d || 1) + shots.length) % shots.length; paint(); };
    const stop = () => { clearInterval(timer); timer = null; };
    const play = () => {
      stop();
      if (reduce || hovered || !visible) return;
      timer = setInterval(() => next(1), 3600);
    };

    paint();
    play();

    device.addEventListener('click', () => { next(1); play(); tick('step'); });
    device.addEventListener('keydown', (e) => {
      if (e.key === 'ArrowRight' || e.key === 'Enter' || e.key === ' ') { e.preventDefault(); next(1); play(); tick('step'); }
      if (e.key === 'ArrowLeft') { e.preventDefault(); next(-1); play(); tick('step'); }
    });
    device.addEventListener('pointerenter', () => { hovered = true; stop(); });
    device.addEventListener('pointerleave', () => { hovered = false; play(); });
    device.addEventListener('focus', () => { hovered = true; stop(); });
    device.addEventListener('blur', () => { hovered = false; play(); });

    if ('IntersectionObserver' in window) {
      new IntersectionObserver((entries) => {
        entries.forEach((en) => { visible = en.isIntersecting; if (visible) play(); else stop(); });
      }, { threshold: 0.3 }).observe(demo);
    }
  });
}

/* ---------- sound ----------
   Off until the visitor turns it on, and nothing plays on load or on scroll.
   Every sound is synthesised here, so the page downloads no audio at all. */
const soundBtn = document.getElementById('soundToggle');
const arUI = document.documentElement.lang === 'ar';
const SND = {
  off: arUI ? '\u0627\u0644\u0635\u0648\u062a \u0645\u0642\u0641\u0648\u0644' : 'Sound off',
  on: arUI ? '\u0627\u0644\u0635\u0648\u062a \u0645\u0641\u062a\u0648\u062d' : 'Sound on',
};
let soundOn = false;
try { soundOn = localStorage.getItem('sound') === 'on'; } catch (e) {}
let actx = null;
let lastTick = 0;

function audioCtx() {
  if (!soundOn) return null;
  const C = window.AudioContext || window.webkitAudioContext;
  if (!C) return null;
  if (!actx) actx = new C();
  if (actx.state === 'suspended') actx.resume().catch(() => {});
  return actx;
}

function tick(kind) {
  if (!soundOn) return;
  const a = audioCtx();
  if (!a) return;
  const now = performance.now();
  if (now - lastTick < 90) return;
  lastTick = now;
  const t = a.currentTime + 0.001;
  const base = kind === 'open' ? 496 : kind === 'theme' ? 392 : 660;
  const osc = a.createOscillator();
  const gain = a.createGain();
  osc.type = 'triangle';
  osc.frequency.setValueAtTime(base, t);
  osc.frequency.exponentialRampToValueAtTime(base * 0.74, t + 0.075);
  gain.gain.setValueAtTime(0.0001, t);
  gain.gain.exponentialRampToValueAtTime(0.05, t + 0.006);
  gain.gain.exponentialRampToValueAtTime(0.0001, t + 0.11);
  osc.connect(gain);
  gain.connect(a.destination);
  osc.start(t);
  osc.stop(t + 0.13);
}

function paintSound() {
  if (!soundBtn) return;
  soundBtn.setAttribute('aria-pressed', String(soundOn));
  const label = soundOn ? SND.on : SND.off;
  soundBtn.setAttribute('aria-label', label);
  soundBtn.setAttribute('title', label);
}
paintSound();
if (soundBtn) {
  soundBtn.addEventListener('click', () => {
    soundOn = !soundOn;
    try { localStorage.setItem('sound', soundOn ? 'on' : 'off'); } catch (e) {}
    paintSound();
    if (soundOn) { audioCtx(); tick('open'); }
  });
}

/* A project card opening is a deliberate click: the card's own media, or one of
   the links inside it. Nothing else in the page ticks on click. */
function cardTicks() {
  document.addEventListener('click', (e) => {
    const hit = e.target.closest('.pcard-media, .mod-links a');
    if (hit) tick('open');
  });
}

/* ---------- small motion ---------- */
function magnetic() {
  if (reduce) return;
  document.querySelectorAll('.btn').forEach((el) => {
    el.addEventListener('pointermove', (e) => {
      if (e.pointerType && e.pointerType !== 'mouse') return;
      const r = el.getBoundingClientRect();
      const dx = ((e.clientX - r.left) / r.width - 0.5) * 12;
      const dy = ((e.clientY - r.top) / r.height - 0.5) * 12;
      el.style.transform = `translate(${dx.toFixed(1)}px, ${dy.toFixed(1)}px)`;
    });
    el.addEventListener('pointerleave', () => { el.style.transform = ''; });
  });
}

function spine() {
  const maps = [...document.querySelectorAll('.layers-map')];
  if (!maps.length) return;
  if (reduce || !hasGsap() || !window.ScrollTrigger) {
    maps.forEach((m) => m.style.setProperty('--spine', '1'));
    return;
  }
  maps.forEach((m) => {
    const set = (self) => m.style.setProperty('--spine', self.progress.toFixed(3));
    window.ScrollTrigger.create({ trigger: m, start: 'top 88%', end: 'bottom 58%', onUpdate: set, onRefresh: set });
  });
}

function langFade() {
  document.querySelectorAll('a.lang').forEach((a) => {
    a.addEventListener('click', (e) => {
      if (reduce || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || e.button !== 0) return;
      e.preventDefault();
      doc.classList.add('is-leaving');
      setTimeout(() => { location.href = a.href; }, 170);
    });
  });
}

function boot() {
  if (hasGsap()) document.documentElement.setAttribute('data-revealed', '1');
  fitName();
  fitText();
  const refit = () => { fitName(); fitText(); requestAnimationFrame(fitText); };
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(refit).catch(() => {});
  let rz;
  addEventListener('resize', () => { clearTimeout(rz); rz = setTimeout(refit, 150); });
  modules();
  walkthroughs();
  typewriter();
  badgeTilt();
  reticle();
  appDemos();
  stack3d();
  magnetic();
  spine();
  langFade();
  cardTicks();
  if (reduce || !hasGsap()) {
    if (window.revealAll) window.revealAll();
    document.querySelectorAll('.part').forEach((p) => (p.style.opacity = 1));
    document.querySelectorAll('.plate-photo').forEach((p) => (p.style.opacity = 1));
    document.querySelectorAll('.plate-edges--full').forEach((p) => (p.style.opacity = 0));
    return;
  }
  loaderDone.then(motion);
}

if (document.readyState === 'complete') boot();
else addEventListener('load', boot);

function typewriter() {
  const el = document.querySelector('[data-tw]');
  if (!el) return;
  const full = el.textContent.trim();
  if (reduce || !hasGsap()) { el.textContent = full; return; }
  el.textContent = '';
  el.classList.add('is-typing');
  let i = 0;
  const tick = () => {
    el.textContent = full.slice(0, ++i);
    if (i < full.length) setTimeout(tick, 38);
    else setTimeout(() => el.classList.remove('is-typing'), 1400);
  };
  setTimeout(tick, 420);
}

function badgeTilt() {
  const plate = document.querySelector('.plate');
  const badge = document.querySelector('[data-badge]');
  if (!plate || !badge || reduce) return;
  plate.addEventListener('pointermove', (e) => {
    const r = plate.getBoundingClientRect();
    const dx = (e.clientX - r.left) / r.width - 0.5;
    const dy = (e.clientY - r.top) / r.height - 0.5;
    badge.style.transform = `perspective(900px) rotate(${-7 + dy * 6}deg) rotateY(${10 - dx * 12}deg) translateZ(0)`;
  });
  plate.addEventListener('pointerleave', () => {
    badge.style.transform = '';
  });
}

/* ---------- theme ---------- */
const themeBtn = document.getElementById('themeToggle');
const isAr = document.documentElement.lang === 'ar';
const LABEL = {
  light: isAr ? '\u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u0646\u0647\u0627\u0631\u064a' : 'Light mode',
  dark: isAr ? '\u0627\u0644\u0648\u0636\u0639 \u0627\u0644\u0644\u064a\u0644\u064a' : 'Dark mode',
};
function setTheme(mode, persist) {
  if (mode === 'light') doc.dataset.theme = 'light';
  else delete doc.dataset.theme;
  const meta = document.querySelector('meta[name="theme-color"]');
  if (meta) meta.setAttribute('content', mode === 'light' ? '#F6F1EC' : '#05090F');
  if (themeBtn) {
    const label = mode === 'light' ? LABEL.dark : LABEL.light;
    themeBtn.setAttribute('aria-pressed', String(mode === 'light'));
    themeBtn.setAttribute('aria-label', label);
    themeBtn.setAttribute('title', label);
  }
  if (window.__paintStack) window.__paintStack();
  if (persist) { try { localStorage.setItem('theme', mode); } catch (e) {} }
}
setTheme(doc.dataset.theme === 'light' ? 'light' : 'dark', false);
if (themeBtn) {
  themeBtn.addEventListener('click', () => {
    setTheme(doc.dataset.theme === 'light' ? 'dark' : 'light', true);
    tick('theme');
  });
}
