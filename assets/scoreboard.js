// 战绩榜: 数据来自 data/scoreboard.json(改 JSON 推送即更新, 见文件内 _comment)。
// 双语字段 {zh,en}, 按 I18N.lang 渲染, 语言切换时重渲染。所有文本转义。
(function () {
  var esc = function (s) {
    return String(s == null ? "" : s).replace(/[&<>"']/g, function (c) {
      return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c];
    });
  };
  var data = null;
  function pick(field) {
    if (!field) return "";
    return field[I18N.lang] || field.zh || field.en || "";
  }
  function render() {
    if (!data) return;
    var headline = document.getElementById("score-headline");
    var lead = document.getElementById("score-lead");
    var cards = document.getElementById("score-cards");
    var tbody = document.getElementById("score-rows");
    var rulesTitle = document.getElementById("score-rules-title");
    var rules = document.getElementById("score-rules");
    if (headline) headline.textContent = pick(data.headline);
    if (lead) lead.textContent = pick(data.lead).replace("{updated}", data.updated || "");
    if (cards) cards.innerHTML = (data.cards || []).map(function (c) {
      return '<div class="card"><div class="tag">' + esc(pick(c.tag)) + '</div>' +
        '<div class="big">' + esc(pick(c.big)) + "</div><p>" + esc(pick(c.text)) + "</p></div>";
    }).join("");
    if (tbody) tbody.innerHTML = (data.rows || []).map(function (r) {
      var cls = ["ok", "wait", "zero"].indexOf(r.status_class) >= 0 ? r.status_class : "wait";
      return "<tr><td>" + esc(pick(r.project)) + '</td><td><span class="pill ' + cls + '">' +
        esc(pick(r.status)) + "</span></td><td>" + esc(pick(r.amount)) + "</td><td>" +
        esc(pick(r.notes)) + "</td></tr>";
    }).join("");
    if (rulesTitle) rulesTitle.textContent = pick(data.rules_title);
    if (rules) rules.textContent = pick(data.rules);
  }
  fetch("data/scoreboard.json", { cache: "no-cache" })
    .then(function (r) { if (!r.ok) throw new Error("HTTP " + r.status); return r.json(); })
    .then(function (d) { data = d; render(); })
    .catch(function (e) {
      var lead = document.getElementById("score-lead");
      if (lead) lead.textContent = I18N.t("scoreFail", e.message);
    });
  document.addEventListener("langchange", render);
})();
