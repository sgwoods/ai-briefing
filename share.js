
(() => {
  document.querySelectorAll("[data-share]").forEach(b => b.addEventListener("click", async ev => {
    ev.preventDefault();
    const url = b.dataset.url || location.href, title = b.dataset.title || document.title;
    if (navigator.share) { try { await navigator.share({title, url}); return; } catch (e) { if (e.name === "AbortError") return; } }
    try { await navigator.clipboard.writeText(url); b.textContent = "Link copied"; } catch (e) { prompt("Copy this link:", url); }
  }));
  document.querySelectorAll("[data-copy]").forEach(b => b.addEventListener("click", async ev => {
    ev.preventDefault();
    const url = b.dataset.url || location.href;
    try { await navigator.clipboard.writeText(url); b.textContent = "Copied"; } catch (e) { prompt("Copy this link:", url); }
  }));
  // Plays on the site, one per player per page view, as GoatCounter events (only where its script is on the page)
  document.querySelectorAll("audio").forEach(a => { let sent = false; a.addEventListener("play", () => {
    if (sent || !window.goatcounter || !window.goatcounter.count) return;
    sent = true;
    const f = (a.currentSrc || a.src || "").split("/").pop();
    window.goatcounter.count({path: "play/" + f, title: "Play " + f, event: true});
  }); });
})();
