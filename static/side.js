// Before the first paint: the side of the mat chosen last time.
try {
  const side = localStorage.getItem("side");
  if (side) document.documentElement.dataset.side = side;
} catch {}
