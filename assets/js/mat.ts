// Rulers, the angle guide, the tape measure, pieces that can be moved and the two sides of the mat.
const root = document.documentElement;
const one = <T extends Element>(s: string) => document.querySelector<T>(s);
const size = (name: string) => parseFloat(getComputedStyle(root).getPropertyValue(name));

function ticks(length: number, edge: number, step: number, flat: boolean): string {
  let path = "";
  for (let i = 0, at = edge; at < length; i++, at += step) {
    const h = i % 5 ? 4 : i % 25 ? 8 : 12;
    path += flat ? `M${at} ${edge}v-${h}` : `M${edge} ${at}h-${h}`;
  }
  return `<path d="${path}" stroke="var(--soft)" fill="none"/>`;
}

function rulers() {
  const u = size("--u"), edge = size("--edge"), across = innerWidth, down = document.body.scrollHeight;
  let a = ticks(across, edge, u / 5, true), b = ticks(down, edge, u / 5, false);
  for (let i = 5; edge + i * u < across; i += 5) a += `<text x="${edge + i * u - 4}" y="${edge / 2}" text-anchor="end">${i}</text>`;
  for (let i = 5; edge + i * u < down; i += 5) b += `<text x="${edge * 0.42}" y="${edge + i * u - 4}" text-anchor="middle">${i}</text>`;
  one(".ruler svg")!.innerHTML = a;
  one(".ruler.down svg")!.innerHTML = b;
}

function angles() {
  const svg = one(".angles"), hero = one(".hero");
  if (!svg || !hero) return;
  const u = size("--u"), edge = size("--edge"), box = hero.getBoundingClientRect(), top = box.top + scrollY, r = u * 7;
  const x = edge + Math.floor((innerWidth - edge) / u - 1) * u, y = Math.ceil((top + box.height - edge) / u - 1) * u + edge - top;
  svg.innerHTML = `<path d="M${x - r} ${y}A${r} ${r} 0 0 1 ${x} ${y - r}"/>` + [30, 45, 60].map((degrees) => {
    const c = Math.cos((degrees * Math.PI) / 180), s = Math.sin((degrees * Math.PI) / 180);
    return `<path d="M${x} ${y}L${x - 3000 * c} ${y - 3000 * s}"/><text x="${x - (r + 8) * c - 26}" y="${y - (r + 8) * s}">${degrees}°</text>`;
  }).join("");
}

// The tape runs back from today. Its unit grows with the oldest post it shows,
// and a post that has no room under its day is joined to it by a bent line.
function tape() {
  const tape = one<HTMLElement>(".tape"), list = one<HTMLElement>(".posts"), svg = one<SVGElement>(".tape svg");
  if (!tape || !list || !svg) return;
  const posts = [...list.children] as HTMLElement[];
  const now = new Date(), today = Date.UTC(now.getFullYear(), now.getMonth(), now.getDate());
  const ages = posts.map((it) => Math.max(0, Math.floor((today - Date.parse(it.querySelector("time")!.dateTime.slice(0, 10))) / 864e5)));
  const oldest = Math.max(...ages);
  const [unit, words] = oldest <= 60 ? [1, ""] : oldest <= 400 ? [7, "week"] : [30.44, "month"];
  const scale = one<HTMLElement>(".scale")!;
  if (words) scale.textContent = scale.dataset[words]!;
  const span = Math.max(36, (oldest / unit) * 1.44) * unit;
  const flat = tape.clientWidth > tape.clientHeight, long = flat ? tape.clientWidth : tape.clientHeight, band = flat ? tape.clientHeight : tape.clientWidth;
  const place = (days: number) => (days / span) * long, end = flat ? innerWidth : long;
  const every = place(unit * 5) < 34 ? 10 : 5;
  let marks = "", text = "";
  for (let i = 1; place(i * unit) < end; i++) {
    const p = place(i * unit), h = i % 5 ? band * 0.22 : band * 0.45;
    marks += flat ? `M${p} ${band}v-${h}` : `M${band} ${p}h-${h}`;
    if (i % every === 0) text += `<text ${flat ? `x="${p + 7}" y="${band * 0.73}"` : `x="6" y="${p + 6}"`}${i % 10 ? "" : ' class="red"'}>${i}</text>`;
  }
  text += flat ? `<text x="14" y="34">${tape.dataset.today}</text>` : "";
  for (const it of posts) it.removeAttribute("style");
  let lead = "";
  if (flat) {
    const wide = long * 0.29, at = ages.map(place);
    list.style.display = "block"; list.style.position = "relative";
    for (let i = 1; i < at.length; i++) at[i] = Math.max(at[i], at[i - 1] + wide);
    for (let i = at.length - 1, limit = long - wide; i >= 0; i--, limit -= wide) at[i] = Math.min(at[i], limit);
    posts.forEach((it, i) => {
      it.style.cssText = `position:absolute;top:2.5rem;left:${at[i]}px;width:${wide}px;padding:0 1rem`;
      const drop = 14 + 6 * (posts.length - i), from = place(ages[i]);
      lead += `<path class="lead" d="M${from} ${band}v${drop}H${at[i]}V${band + 40 + it.offsetHeight}"/>`;
    });
    list.style.height = `${40 + Math.max(...posts.map((it) => it.offsetHeight))}px`;
  } else {
    list.removeAttribute("style");
    const top = tape.getBoundingClientRect().top;
    posts.forEach((it, i) => {
      const y = it.getBoundingClientRect().top - top + 12;
      lead += `<path class="lead" d="M${band} ${place(ages[i])}h${4 + 4 * (i % 2)}V${y}H${band + 20}"/>`;
    });
  }
  svg.innerHTML = `<path d="${marks}"/>${text}${lead}`;
}

const draw = () => { tape(); rulers(); angles(); };
draw();
document.fonts.ready.then(draw);
addEventListener("resize", draw);
let height = 0;
new ResizeObserver(() => { if (document.body.scrollHeight !== height) { height = document.body.scrollHeight; rulers(); } }).observe(document.body);
addEventListener("pointermove", (e) => { root.style.setProperty("--x", `${e.clientX}px`); root.style.setProperty("--y", `${e.pageY}px`); }, { passive: true });

// Pieces can be pushed around the mat with a mouse; a push is not a click.
const pieces = [...document.querySelectorAll<HTMLElement>(".cut .l, .cut .of, .table li")];
const tidy = one<HTMLButtonElement>(".tidy")!;
const moved = new Map<HTMLElement, [number, number]>();
let pushed = false;
for (const it of pieces) {
  it.addEventListener("dragstart", (e) => e.preventDefault());
  it.addEventListener("pointerdown", (e) => {
    if (e.pointerType === "touch" || e.button) return;
    const [dx, dy] = moved.get(it) ?? [0, 0];
    pushed = false;
    const move = (to: PointerEvent) => {
      const x = to.clientX - e.clientX, y = to.clientY - e.clientY;
      if (!pushed && Math.hypot(x, y) < 6) return;
      pushed = true;
      moved.set(it, [dx + x, dy + y]);
      it.classList.add("held");
      it.style.setProperty("--dx", `${dx + x}px`);
      it.style.setProperty("--dy", `${dy + y}px`);
      tidy.hidden = false;
    };
    const drop = () => { removeEventListener("pointermove", move); removeEventListener("pointerup", drop); removeEventListener("pointercancel", drop); it.classList.remove("held"); };
    addEventListener("pointermove", move);
    addEventListener("pointerup", drop);
    addEventListener("pointercancel", drop);
  });
  it.addEventListener("click", (e) => { if (pushed) { e.preventDefault(); pushed = false; } });
}
tidy.addEventListener("click", () => {
  for (const it of moved.keys()) { it.style.removeProperty("--dx"); it.style.removeProperty("--dy"); }
  moved.clear();
  tidy.hidden = true;
});

one(".flip")!.addEventListener("click", () => {
  const now = root.dataset.side ?? (matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");
  const side = now === "dark" ? "light" : "dark";
  const turn = () => { root.dataset.side = side; };
  try { localStorage.setItem("side", side); } catch {}
  if (document.startViewTransition) document.startViewTransition(turn); else turn();
});

// Wide code scrolls sideways, with the keyboard too.
for (const it of document.querySelectorAll<HTMLElement>(".prose pre")) if (it.scrollWidth > it.clientWidth) it.tabIndex = 0;
