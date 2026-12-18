<!DOCTYPE html>
<html lang="nl-NL">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Solid ID &amp; video.edu.nl (SURF PeerTube) — Dual-Viewport Studio</title>
  <style>
    :root {
      color-scheme: light;
      --bg: #FFFFFF;
      --surface: #F6F5F0;
      --surface-alt: #EAE7DD;
      --ink: #111921;
      --muted: #2B343E;
      --accent: #A31C1C;
      --accent-hover: #7D1313;
      --accent-soft: #FDECEC;
      --brand: #0B3D6B;
      --brand-dark: #072847;
      --ok: #0E5A36;
      --ok-soft: #E3F5EC;
      --border: #5C6F82;
      --border-strong: #111921;
      --focus: 3px solid #A31C1C;
      --radius: 8px;
      --left-width: 52%;
      --font-sans: system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      --font-serif: Georgia, "Times New Roman", serif;
      --font-mono: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
    }

    *, *::before, *::after { box-sizing: border-box; }
    html, body {
      margin: 0; padding: 0; height: 100%;
      background: var(--bg); color: var(--ink);
      font-family: var(--font-sans); font-size: 14px; line-height: 1.5;
    }
    :focus-visible { outline: var(--focus); outline-offset: 2px; }

    .skip-link {
      position: absolute; top: -120px; left: 12px; z-index: 999;
      background: var(--accent); color: #FFFFFF;
      padding: 12px 18px; border-radius: var(--radius);
      font-weight: 800; text-decoration: none; min-height: 44px;
    }
    .skip-link:focus { top: 12px; }

    .app-shell { display: flex; min-height: 100vh; width: 100%; }

    .vp1 {
      position: fixed; top: 0; left: 0;
      width: var(--left-width); height: 100vh;
      background: var(--bg); border-right: 2px solid var(--border);
      display: flex; flex-direction: column; overflow: hidden; z-index: 20;
    }
    body.vp1-fullscreen .vp1 { width: 100vw !important; border-right: none; }
    body.vp1-fullscreen .splitter, body.vp1-fullscreen .vp2 { display: none !important; }

    .topbar {
      background: var(--surface); border-bottom: 3px solid var(--accent);
      padding: 8px 12px; display: flex; flex-wrap: wrap;
      align-items: center; justify-content: space-between; gap: 8px; flex-shrink: 0;
    }
    .brand {
      font-family: var(--font-serif); font-weight: 800;
      font-size: 0.98rem; color: var(--brand);
    }

    .vp1-body {
      flex: 1; overflow-y: auto; padding: 12px;
      display: flex; flex-direction: column; gap: 10px;
    }

    .splitter {
      position: fixed; top: 0; left: var(--left-width);
      width: 8px; height: 100vh; background: var(--surface-alt);
      cursor: col-resize; transform: translateX(-50%); z-index: 30;
      border-left: 1px solid var(--border); border-right: 1px solid var(--border);
    }
    .splitter:hover, .splitter:focus-visible { background: var(--accent); }

    .vp2 {
      margin-left: var(--left-width); width: calc(100% - var(--left-width));
      min-height: 100vh; display: flex; flex-direction: column; background: var(--bg);
    }
    .vp2-body {
      flex: 1; padding: 12px 14px 28px;
      display: flex; flex-direction: column; gap: 12px;
    }

    .card {
      background: var(--surface); border: 2px solid var(--border);
      border-top: 4px solid var(--brand); border-radius: var(--radius);
      padding: 10px 12px; display: flex; flex-direction: column; gap: 9px;
    }
    .card.meekrap { border-top-color: var(--accent); }
    .card h2, .card h3 { margin: 0; font-family: var(--font-serif); color: var(--brand); font-size: 1.04rem; }

    .subcard {
      background: var(--bg); border: 1.5px solid var(--border);
      border-left: 4px solid var(--brand); border-radius: 6px;
      padding: 8px 10px; display: flex; flex-direction: column; gap: 4px;
    }

    .row { display: flex; flex-wrap: wrap; gap: 6px; align-items: center; }
    .row-between { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; justify-content: space-between; }
    .field-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px; }

    .btn, .btn-link {
      min-height: 44px; min-width: 44px; padding: 7px 12px;
      border: 2px solid var(--border-strong); border-radius: 6px;
      background: var(--bg); color: var(--ink);
      font-family: inherit; font-size: 13px; font-weight: 700;
      cursor: pointer; text-decoration: none;
      display: inline-flex; align-items: center; justify-content: center; gap: 6px;
    }
    .btn:hover, .btn-link:hover { background: var(--surface-alt); border-color: var(--brand); }
    .btn-primary { background: var(--brand); border-color: var(--brand); color: #FFFFFF; }
    .btn-primary:hover { background: var(--brand-dark); }
    .btn-accent { background: var(--accent); border-color: var(--accent); color: #FFFFFF; }
    .btn-accent:hover { background: var(--accent-hover); }
    .btn-ok { background: var(--ok); border-color: var(--ok); color: #FFFFFF; }

    input[type="text"], input[type="url"], textarea {
      width: 100%; min-height: 44px; padding: 6px 9px;
      border: 2px solid var(--border-strong); border-radius: 6px;
      background: var(--bg); color: var(--ink); font-family: inherit; font-size: 13px;
    }
    label.field { display: flex; flex-direction: column; gap: 3px; font-size: 12px; font-weight: 700; color: var(--muted); }

    .pill {
      display: inline-block; padding: 2px 9px; border-radius: 999px;
      font-family: var(--font-mono); font-size: 0.72rem; font-weight: 700;
      border: 2px solid var(--brand); color: var(--brand); background: var(--bg);
    }
    .pill-accent { background: var(--accent-soft); color: var(--accent); border-color: var(--accent); }
    .pill-ok { background: var(--ok-soft); color: var(--ok); border-color: var(--ok); }
    .mono { font-family: var(--font-mono); font-size: 0.78rem; word-break: break-word; }
    .muted { color: var(--muted); font-size: 0.84rem; }

    .code-box {
      margin: 0; padding: 9px; background: var(--bg); border: 1.5px solid var(--border);
      border-radius: 6px; font-family: var(--font-mono); font-size: 0.76rem;
      max-height: 190px; overflow: auto; white-space: pre-wrap; word-break: break-word;
    }

    video.player {
      width: 100%; max-height: 58vh; background: #000000;
      border: 2px solid var(--border-strong); border-radius: 6px; display: block;
    }
    body.vp1-fullscreen video.player { max-height: 76vh; }

    .toast {
      position: fixed; right: 16px; bottom: 16px; z-index: 90;
      background: var(--accent); color: #FFFFFF;
      border: 2px solid #FFFFFF; border-radius: 8px;
      padding: 9px 14px; font-weight: 800; font-size: 13px; display: none;
    }
    .toast.is-open { display: block; }

    @media (max-width: 900px) {
      .vp1 { position: relative; width: 100%; height: auto; border-right: none; border-bottom: 3px solid var(--accent); }
      .splitter { display: none; }
      .vp2 { margin-left: 0; width: 100%; }
      .field-grid { grid-template-columns: 1fr; }
    }
  </style>
</head>
<body>
  <a href="#hoofdinhoud" class="skip-link">Direct naar hoofdinhoud</a>
  <div id="app"></div>
  <div id="toast" class="toast" role="status" aria-live="polite"></div>

  <script>
    (function () {
      "use strict";

      function el(tag, attrs, children) {
        const n = document.createElement(tag);
        if (attrs) {
          Object.keys(attrs).forEach(function (k) {
            const v = attrs[k];
            if (k === "className") n.className = v;
            else if (k === "text") n.textContent = String(v);
            else if (k === "value" && (tag === "input" || tag === "textarea")) n.value = v == null ? "" : String(v);
            else if (k.startsWith("on") && typeof v === "function") n.addEventListener(k.slice(2).toLowerCase(), v);
            else if (v !== null && v !== undefined && v !== false) n.setAttribute(k, String(v));
          });
        }
        if (children !== undefined && children !== null) {
          (function add(p, c) {
            if (c === null || c === undefined || c === false) return;
            if (Array.isArray(c)) { c.forEach(function (s) { add(p, s); }); return; }
            p.appendChild(typeof c === "string" ? document.createTextNode(c) : c);
          })(n, children);
        }
        return n;
      }

      function clearNode(n) { while (n && n.firstChild) n.removeChild(n.firstChild); }
      function clean(s) { return String(s == null ? "" : s).replace(/\s+/g, " ").trim(); }
      function ttlStr(s) { return clean(s).replace(/\\/g, "\\\\").replace(/"/g, '\\"'); }
      function fmtTime(sec) {
        const s = Math.max(0, Math.floor(sec || 0));
        return String(Math.floor(s / 60)).padStart(2, "0") + ":" + String(s % 60).padStart(2, "0");
      }

      let toastTimer = null;
      function showToast(msg) {
        const t = document.getElementById("toast");
        if (!t) return;
        t.textContent = msg;
        t.classList.add("is-open");
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { t.classList.remove("is-open"); }, 3000);
      }

      function downloadBlob(content, mime, filename) {
        const blob = new Blob([content], { type: mime + ";charset=utf-8" });
        const url = URL.createObjectURL(blob);
        const a = el("a", { href: url, download: filename });
        document.body.appendChild(a);
        a.click();
        document.body.removeChild(a);
        setTimeout(function () { URL.revokeObjectURL(url); }, 1000);
        showToast("Gedownload: " + filename);
      }

      function detectMediaMime(url, fallback) {
        const c = String(url || "").split("?")[0].split("#")[0].toLowerCase();
        if (c.endsWith(".webm")) return "video/webm";
        if (c.endsWith(".mp4") || c.endsWith(".m4v")) return "video/mp4";
        if (c.endsWith(".ogv") || c.endsWith(".ogg")) return "video/ogg";
        if (c.endsWith(".mov")) return "video/quicktime";
        if (c.endsWith(".m3u8")) return "application/vnd.apple.mpegurl";
        if (c.endsWith(".mp3")) return "audio/mpeg";
        if (c.endsWith(".wav")) return "audio/wav";
        return fallback || "video/mp4";
      }

      function buildSolidJsonLd(profile) {
        const sid = profile.solid_card_id || "";
        const base = sid.split("#", 1)[0].replace(/\/+$/, "");
        return {
          "@context": [
            "https://www.w3.org/ns/activitystreams",
            { foaf: "http://xmlns.com/foaf/0.1/", solid: "http://www.w3.org/ns/solid/terms#", ldp: "http://www.w3.org/ns/ldp#" }
          ],
          "@id": sid || null,
          "@type": ["foaf:Person", "solid:Profile", "ldp:RDFSource"],
          "foaf:name": profile.name || null,
          "foaf:nick": profile.handle || null,
          "solid:publicTypeIndex": base ? base + "/publicTypeIndex.ttl" : "",
          "schema:homeLocation": profile.location || "",
          "mastodon": profile.mastodon || ""
        };
      }

      function buildSolidTurtle(profile) {
        const sid = profile.solid_card_id || "https://jannagoijarts.solid.local/profile/card#me";
        const base = sid.split("#", 1)[0].replace(/\/+$/, "");
        return [
          "@prefix foaf: <http://xmlns.com/foaf/0.1/> .",
          "@prefix solid: <http://www.w3.org/ns/solid/terms#> .",
          "@prefix ldp: <http://www.w3.org/ns/ldp#> .",
          "@prefix schema: <https://schema.org/> .",
          "",
          "<" + sid + "> a foaf:Person, solid:Profile, ldp:RDFSource ;",
          '  foaf:name "' + ttlStr(profile.name) + '"@nl ;',
          '  foaf:nick "' + ttlStr(profile.handle) + '" ;',
          "  solid:publicTypeIndex <" + base + "/publicTypeIndex.ttl> ;",
          '  schema:homeLocation "' + ttlStr(profile.location) + '" .'
        ].join("\n");
      }

      function buildSolidAcl(profile) {
        const sid = profile.solid_card_id || "https://jannagoijarts.solid.local/profile/card#me";
        return [
          "@prefix acl: <http://www.w3.org/ns/auth/acl#> .",
          "@prefix foaf: <http://xmlns.com/foaf/0.1/> .",
          "",
          "<#owner> a acl:Authorization ;",
          "  acl:agent <" + sid + "> ;",
          "  acl:accessTo <./card> ;",
          "  acl:default <.> ;",
          "  acl:mode acl:Read, acl:Write, acl:Control .",
          "",
          "<#public> a acl:Authorization ;",
          "  acl:agentClass foaf:Agent ;",
          "  acl:accessTo <./card> ;",
          "  acl:mode acl:Read ."
        ].join("\n");
      }

      async function fetchPeerTubeStream(rawUrl) {
        const u = new URL(String(rawUrl || "").trim());
        const m = u.pathname.match(/\/(?:w|videos\/watch|videos\/embed)\/([A-Za-z0-9_-]+)/);
        if (!m) {
          return {
            id: "url-" + Date.now(),
            platform: u.hostname || "Directe URL",
            title: u.pathname.split("/").pop() || "Videostream",
            author: "",
            description: "Directe videostream toegevoegd via URL.",
            canonicalUrl: "",
            src: rawUrl,
            mime: detectMediaMime(rawUrl),
            poster: "",
            captionUrl: "",
            captionLang: "nl",
            pins: []
          };
        }
        const apiUrl = u.origin + "/api/v1/videos/" + m[1];
        const res = await fetch(apiUrl);
        if (!res.ok) throw new Error("PeerTube API antwoordde met HTTP " + res.status);
        const data = await res.json();
        const mediaFile =
          (data.files || []).find(function (f) { return f.fileUrl && /\.(mp4|webm)/i.test(f.fileUrl); }) ||
          (data.streamingPlaylists && data.streamingPlaylists[0] && (data.streamingPlaylists[0].files || []).find(function (f) { return f.fileUrl; }));
        if (!mediaFile || !mediaFile.fileUrl) throw new Error("Geen directe MP4/WebM gevonden in API-respons.");
        return {
          id: "pt-" + m[1],
          platform: u.hostname,
          title: data.name || ("PeerTube " + m[1]),
          author: (data.account && data.account.displayName) || (data.channel && data.channel.displayName) || "",
          description: data.description || "",
          canonicalUrl: u.origin + "/w/" + m[1],
          src: mediaFile.fileUrl,
          mime: detectMediaMime(mediaFile.fileUrl),
          poster: data.thumbnailPath ? (u.origin + data.thumbnailPath) : "",
          captionUrl: "",
          captionLang: "en",
          pins: []
        };
      }

      const state = {
        fullscreen: false,
        leftWidth: 52,
        speed: 1,
        loopA: null,
        loopB: null,
        solidFormat: "jsonld",
        statusMsg: "video.edu.nl (SURF PeerTube) staat direct klaar.",
        solidProfile: {
          name: "Janna Goijarts",
          handle: "@jannagoijarts@mastodon.social",
          solid_card_id: "https://jannagoijarts.solid.local/profile/card#me",
          location: "Laren, Nederland",
          mastodon: "https://mastodon.social/@jannagoijarts"
        },
        activeMedia: {
          id: "pt-surf-2026",
          platform: "video.edu.nl (SURF)",
          title: "Advanced Computing User Day 2026",
          author: "SURF",
          description: "The day for users from the advanced computing community in research and business. Learn from other users, hear about the latest developments, gain inspiration, and connect with like-minded professionals.",
          canonicalUrl: "https://video.edu.nl/w/foymptPGZc4r9JQ6HZ4jGL",
          src: "https://objectstore.surf.nl/cf09b3dd8a454e84aff76b325d8c4e4f:web-videos/15f6ca63-27c3-4b3c-bb7b-66e26e4496eb-720.mp4",
          mime: "video/mp4",
          poster: "https://video.edu.nl/lazy-static/thumbnails/ecd72a32-5610-4323-971e-674eb50fe52b.png",
          captionUrl: "https://objectstore.surf.nl/cf09b3dd8a454e84aff76b325d8c4e4f:captions/67945760-6985-4810-b5a7-16059bf12936-en.vtt",
          captionLang: "en",
          pins: []
        }
      };

      let currentVideoEl = null;

      function initSplitter(splitter) {
        let dragging = false;
        splitter.addEventListener("pointerdown", function () { dragging = true; });
        window.addEventListener("pointermove", function (ev) {
          if (!dragging) return;
          state.leftWidth = Math.min(75, Math.max(30, (ev.clientX / window.innerWidth) * 100));
          document.documentElement.style.setProperty("--left-width", state.leftWidth + "%");
        });
        window.addEventListener("pointerup", function () { dragging = false; });
      }

      function render() {
        const root = document.getElementById("app");
        clearNode(root);
        document.body.classList.toggle("vp1-fullscreen", state.fullscreen);
        document.documentElement.style.setProperty("--left-width", state.leftWidth + "%");

        const item = state.activeMedia;
        const activeMime = item.mime || detectMediaMime(item.src);

        const videoEl = el("video", {
          className: "player",
          controls: "controls",
          preload: "metadata",
          crossorigin: item.isBlobUrl ? null : "anonymous",
          poster: item.poster || "",
          "aria-label": item.title
        }, [
          el("source", { src: item.src, type: activeMime }),
          item.captionUrl ? el("track", { kind: "captions", srclang: item.captionLang || "en", label: (item.captionLang || "en").toUpperCase(), src: item.captionUrl, default: "default" }) : null
        ]);
        currentVideoEl = videoEl;
        videoEl.addEventListener("loadedmetadata", function () { videoEl.playbackRate = state.speed; });
        videoEl.addEventListener("timeupdate", function () {
          if (state.loopA !== null && state.loopB !== null && state.loopB > state.loopA && videoEl.currentTime >= state.loopB) {
            videoEl.currentTime = state.loopA;
          }
        });

        /* VIEWPORT 1: VIDEO.EDU.NL SPELER */
        const vp1 = el("section", { className: "vp1", "aria-label": "Viewport 1: video.edu.nl speler" }, [
          el("div", { className: "topbar" }, [
            el("div", { className: "brand", id: "hoofdinhoud", text: "VP1 · video.edu.nl (SURF PeerTube)" }),
            el("div", { className: "row" }, [
              el("span", { className: "pill pill-ok", text: activeMime }),
              el("button", {
                className: "btn " + (state.fullscreen ? "btn-accent" : ""), type: "button",
                text: state.fullscreen ? "Splitsing (Esc)" : "Volle viewport",
                onClick: function () { state.fullscreen = !state.fullscreen; render(); }
              })
            ])
          ]),
          el("div", { className: "vp1-body" }, [
            el("div", { className: "card meekrap" }, [
              el("div", { className: "row-between" }, [
                el("span", { className: "pill", text: item.platform }),
                item.author ? el("span", { className: "mono muted", text: "Auteur: " + item.author }) : null
              ]),
              el("h2", { text: item.title }),
              videoEl,
              el("div", { className: "row" }, [
                el("button", { className: "btn", type: "button", text: "-15s", onClick: function () { videoEl.currentTime = Math.max(0, videoEl.currentTime - 15); } }),
                el("button", { className: "btn", type: "button", text: "+15s", onClick: function () { videoEl.currentTime = Math.min(videoEl.duration || 99999, videoEl.currentTime + 15); } }),
                [0.75, 1, 1.25, 1.5, 2].map(function (spd) {
                  return el("button", {
                    className: "btn " + (state.speed === spd ? "btn-primary" : ""), type: "button",
                    text: spd + "×",
                    onClick: function () { state.speed = spd; videoEl.playbackRate = spd; showToast("Snelheid: " + spd + "×"); render(); }
                  });
                })
              ]),
              item.description ? el("p", { className: "muted", style: "margin:0;", text: item.description }) : null,
              item.canonicalUrl ? el("a", { className: "btn-link", href: item.canonicalUrl, target: "_blank", rel: "noopener noreferrer", text: "Open bron op video.edu.nl" }) : null
            ])
          ])
        ]);

        const splitter = el("div", { className: "splitter", role: "separator", "aria-orientation": "vertical", tabindex: "0" });
        initSplitter(splitter);

        /* VIEWPORT 2: SOLID ID & VIDEO INLEZEN */
        const sp = state.solidProfile;
        const solidPreviewText = state.solidFormat === "ttl"
          ? buildSolidTurtle(sp)
          : state.solidFormat === "acl"
            ? buildSolidAcl(sp)
            : JSON.stringify(buildSolidJsonLd(sp), null, 2);

        const urlInp = el("input", { type: "url", placeholder: "https://video.edu.nl/w/..." });
        const localVidInp = el("input", {
          type: "file", accept: "video/webm,.webm,video/mp4,.mp4,video/ogg,.ogv", style: "display:none;",
          onChange: function (ev) {
            const f = ev.target.files && ev.target.files[0]; if (!f) return;
            state.activeMedia = {
              id: "local-" + Date.now(), platform: "Lokaal bestand (RAM)",
              title: f.name.replace(/\.[^.]+$/, ""), author: sp.name,
              description: "Lokaal ingeladen via Object URL.", canonicalUrl: "",
              src: URL.createObjectURL(f), mime: f.type || detectMediaMime(f.name, "video/webm"),
              isBlobUrl: true, poster: "", captionUrl: "", captionLang: "nl", pins: []
            };
            state.statusMsg = "Lokale video geladen: " + f.name;
            showToast("Video geladen: " + f.name);
            render();
          }
        });

        const vp2 = el("main", { className: "vp2", "aria-label": "Viewport 2: Solid ID & video.edu.nl beheer" }, [
          el("div", { className: "topbar" }, [
            el("div", { className: "brand", text: "VP2 · Solid ID (WebID) & Video Inlezen" }),
            el("span", { className: "pill pill-accent", text: sp.handle })
          ]),
          el("div", { className: "vp2-body" }, [
            /* Solid ID kaart */
            el("div", { className: "card meekrap" }, [
              el("h3", { text: "1. Solid ID (WebID Profiel)" }),
              el("div", { className: "field-grid" }, [
                el("label", { className: "field" }, ["Naam", el("input", { type: "text", value: sp.name, onInput: function (e) { sp.name = e.target.value; } })]),
                el("label", { className: "field" }, ["Handle (Mastodon / Fediverse)", el("input", { type: "text", value: sp.handle, onInput: function (e) { sp.handle = e.target.value; } })]),
                el("label", { className: "field" }, ["Solid Card ID (WebID URL)", el("input", { type: "url", value: sp.solid_card_id, onInput: function (e) { sp.solid_card_id = e.target.value; } })]),
                el("label", { className: "field" }, ["Locatie", el("input", { type: "text", value: sp.location, onInput: function (e) { sp.location = e.target.value; } })])
              ]),
              el("div", { className: "row" }, [
                el("button", { className: "btn " + (state.solidFormat === "jsonld" ? "btn-primary" : ""), type: "button", text: "JSON-LD", onClick: function () { state.solidFormat = "jsonld"; render(); } }),
                el("button", { className: "btn " + (state.solidFormat === "ttl" ? "btn-primary" : ""), type: "button", text: "Turtle (.ttl)", onClick: function () { state.solidFormat = "ttl"; render(); } }),
                el("button", { className: "btn " + (state.solidFormat === "acl" ? "btn-primary" : ""), type: "button", text: "WebACL (.acl)", onClick: function () { state.solidFormat = "acl"; render(); } }),
                el("button", { className: "btn btn-ok", type: "button", text: "Download " + state.solidFormat.toUpperCase(), onClick: function () {
                  if (state.solidFormat === "jsonld") downloadBlob(JSON.stringify(buildSolidJsonLd(sp), null, 2), "application/ld+json", "solid-card.jsonld");
                  else if (state.solidFormat === "ttl") downloadBlob(buildSolidTurtle(sp), "text/turtle", "card.ttl");
                  else downloadBlob(buildSolidAcl(sp), "text/turtle", ".acl");
                } })
              ]),
              el("pre", { className: "code-box", text: solidPreviewText })
            ]),

            /* Video.edu.nl / PeerTube / .webm inlezen */
            el("div", { className: "card" }, [
              el("h3", { text: "2. video.edu.nl / PeerTube of lokaal .webm inlezen" }),
              el("div", { className: "row" }, [
                localVidInp,
                el("div", { style: "flex:1;min-width:220px;" }, [urlInp]),
                el("button", {
                  className: "btn btn-primary", type: "button", text: "Lees URL in",
                  onClick: async function () {
                    const raw = urlInp.value.trim(); if (!raw) return;
                    state.statusMsg = "Bezig met inlezen via PeerTube API..."; render();
                    try {
                      state.activeMedia = await fetchPeerTubeStream(raw);
                      state.statusMsg = "Geladen: " + state.activeMedia.title + " (" + state.activeMedia.mime + ")";
                    } catch (e) {
                      state.statusMsg = "Fout: " + (e.message || String(e));
                    }
                    render();
                  }
                }),
                el("button", { className: "btn btn-accent", type: "button", text: "Upload .webm / .mp4", onClick: function () { localVidInp.click(); } })
              ]),
              el("div", { className: "mono muted", role: "status", "aria-live": "polite", text: state.statusMsg })
            ]),

            /* Links uit jouw Mastodon-bericht */
            el("div", { className: "card" }, [
              el("h3", { text: "3. Gekoppelde projectlinks" }),
              el("div", { className: "row" }, [
                el("a", { className: "btn-link", href: "https://kluis-nine.vercel.app/archiefmaatje.html", target: "_blank", rel: "noopener noreferrer", text: "archiefmaatje.html" }),
                el("a", { className: "btn-link", href: "https://linkedon-sigma.vercel.app/linkedon_knooppunt_volledig_canvas.html", target: "_blank", rel: "noopener noreferrer", text: "linkedon_knooppunt_volledig_canvas.html" }),
                el("a", { className: "btn-link", href: "https://en.wikipedia.org/wiki/Solid_project", target: "_blank", rel: "noopener noreferrer", text: "Solid project (Wikipedia)" })
              ])
            ])
          ])
        ]);

        root.appendChild(el("div", { className: "app-shell" }, [vp1, splitter, vp2]));
      }

      document.addEventListener("keydown", function (ev) {
        if (ev.key === "Escape" && state.fullscreen) { state.fullscreen = false; render(); }
      });

      render();
    })();
  </script>
</body>
</html>
