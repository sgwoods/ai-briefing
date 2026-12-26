<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:itunes="http://www.itunes.com/dtds/podcast-1.0.dtd" xmlns:content="http://purl.org/rss/1.0/modules/content/">
<xsl:output method="html" encoding="UTF-8" indent="yes" doctype-system="about:legacy-compat"/>
<xsl:template match="/rss/channel">
<html lang="en"><head><meta charset="utf-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title><xsl:value-of select="title"/> (podcast feed)</title>
<style>:root{--teal:#3e7e8a;--deep:#1e4a52;--pale:#eef4f5;--ink:#14272b;--muted:#5b6d71;--wave:#b9d3d7;--line:#d3e2e5;--panel:#ffffff;--on-teal:#e8f5f7;--on-deep:#9fcfd6;--gold:#f2b84b;--font:Inter, 'Helvetica Neue', Arial, sans-serif}
@media (prefers-color-scheme:dark){:root{--teal:#3e7e8a;--deep:#1e4a52;--pale:#0f2226;--ink:#e4eef0;--muted:#9cb6bb;--wave:#3f6f78;--line:#24444c;--panel:#16303a;--on-teal:#e8f5f7;--on-deep:#9fcfd6;--gold:#f2b84b}}

*{box-sizing:border-box}html{color-scheme:light dark}
body{margin:0;color:var(--ink);background:var(--pale);font:17px/1.6 var(--font)}
a{color:var(--teal)}
@media (prefers-color-scheme:dark){a{color:var(--on-deep)}}
.mast{background:var(--teal);color:#fff}.mast .in{max-width:780px;margin:0 auto;padding:18px 20px;display:flex;gap:14px;align-items:center}
.mast img{width:64px;height:64px;border-radius:12px;flex:none}.mast h1{font-size:24px;line-height:1.15;margin:0}
.mast a{color:var(--on-teal);font-size:13px}
.shell{max-width:780px;margin:0 auto;padding:22px 20px 60px}
.panel{background:var(--panel);border:1px solid var(--line);border-radius:16px;padding:18px 20px;margin:0 0 18px}
.panel h2{margin:0 0 8px;font-size:20px}.muted{color:var(--muted)}.small{font-size:14px}
.feedrow{display:flex;gap:10px;flex-wrap:wrap;align-items:center;margin:10px 0}
code{background:var(--pale);border:1px solid var(--line);border-radius:8px;padding:6px 10px;font-size:14px;word-break:break-all}
.actions{display:flex;flex-wrap:wrap;gap:10px;margin-top:10px}
.button,button{display:inline-flex;padding:9px 16px;border-radius:999px;background:var(--panel);border:1px solid var(--line);
color:var(--ink);text-decoration:none;font:inherit;font-size:14px;font-weight:600;cursor:pointer}
.button:hover,button:hover{border-color:var(--teal)}
.button.primary{background:var(--teal);border-color:var(--teal);color:#fff}
.ep{border-top:1px solid var(--line);padding:14px 0}.ep:first-of-type{border-top:0}
.ep h3{margin:0 0 2px;font-size:17px}.ep audio{width:100%;margin-top:8px}
</style>
<script>
var u = location.href.split('#')[0];
var bare = u.replace(/^https?:\/\//, '');
function setHref(id, v) { var el = document.getElementById(id); if (el) { el.href = v; } }
document.addEventListener('DOMContentLoaded', function () {
  document.getElementById('feedurl').textContent = u;
  setHref('lk-apple', 'podcast://' + bare);
  setHref('lk-overcast', 'overcast://x-callback-url/add?url=' + encodeURIComponent(u));
  setHref('lk-pocket', 'pktc://subscribe/' + bare);
  document.getElementById('copy').addEventListener('click', function () {
    var b = this;
    if (navigator.clipboard) { navigator.clipboard.writeText(u).then(function () { b.textContent = 'Copied'; }); }
  });
});
</script></head>
<body>
<div class="mast"><div class="in">
<xsl:if test="itunes:image/@href"><img alt=""><xsl:attribute name="src"><xsl:value-of select="itunes:image/@href"/></xsl:attribute></img></xsl:if>
<div><h1><xsl:value-of select="title"/></h1><a><xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute>Back to the site</a></div>
</div></div>
<div class="shell">
<div class="panel"><p style="margin-top:0"><xsl:value-of select="description"/></p></div>
<div class="panel"><h2>This is a podcast feed</h2>
<p>Copy this address into your podcast app to subscribe.</p>
<div class="feedrow"><code id="feedurl"></code><button type="button" id="copy">Copy feed URL</button></div>
<div class="actions">
<a class="button primary" id="lk-apple" href="#">Apple Podcasts</a>
<a class="button" id="lk-overcast" href="#">Overcast</a>
<a class="button" id="lk-pocket" href="#">Pocket Casts</a></div>
<p class="small muted">Other apps: look for "Add by URL" or "Add RSS feed" and paste the address.</p></div>
<div class="panel"><h2>Latest episodes</h2>
<xsl:for-each select="item[position() &lt;= 15]">
<div class="ep"><h3><a><xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute><xsl:value-of select="title"/></a></h3>
<div class="small muted"><xsl:value-of select="substring(pubDate, 1, 16)"/></div>
<p class="small"><xsl:value-of select="description"/></p>
<xsl:if test="enclosure/@url"><audio controls="controls" preload="none"><xsl:attribute name="src"><xsl:value-of select="enclosure/@url"/></xsl:attribute></audio></xsl:if>
</div></xsl:for-each></div>
</div></body></html>
</xsl:template>
</xsl:stylesheet>
