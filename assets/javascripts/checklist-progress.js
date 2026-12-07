/* =========================================================================
   checklist-progress.js — persiste o estado de checklists (pymdownx.tasklist
   com clickable_checkbox: true, ver mkdocs.yml) no localStorage, por página, e
   mostra um contador "X de Y concluídos" acima de cada checklist + um link
   pra zerar o progresso dela.

   Usado pelo Guia rápido (uma checklist de passos que o usuário marca
   conforme realiza) — mas funciona em QUALQUER checklist de qualquer página,
   sem precisar de configuração por página.

   Cada checkbox é identificado por (caminho da página + posição dentro da
   lista) — se o conteúdo da checklist mudar de ordem numa edição futura, o
   progresso salvo pode não bater mais com o passo certo; pior caso aceitável
   é o usuário rever/remarcar, não um erro.

   Mesmo padrão de nav-zones.js: função isolada, document$ do Material com
   fallback pra DOMContentLoaded, localStorage sempre protegido por
   try/catch (nunca quebra se estiver indisponível, ex. navegação privada).
   ========================================================================= */
(function () {
  function storageKey(pagePath, index) {
    return "herbflow-guide:checklist:" + pagePath + ":" + index;
  }

  function safeGet(key) {
    try {
      return window.localStorage.getItem(key);
    } catch (e) {
      return null;
    }
  }

  function safeSet(key, value) {
    try {
      window.localStorage.setItem(key, value);
    } catch (e) {
      /* silencioso -- só não persiste desta vez */
    }
  }

  function safeRemove(key) {
    try {
      window.localStorage.removeItem(key);
    } catch (e) {}
  }

  function updateProgress(boxes, progressEl) {
    var total = boxes.length;
    var done = 0;
    boxes.forEach(function (box) {
      if (box.checked) done++;
    });
    progressEl.textContent = done + " de " + total + " passo(s) concluído(s)";
    progressEl.classList.toggle(
      "checklist-progress--done",
      total > 0 && done === total
    );
  }

  function setupChecklist(list, pagePath) {
    var boxes = Array.prototype.slice.call(
      list.querySelectorAll('input[type="checkbox"]')
    );
    if (!boxes.length) return;

    var progressEl = document.createElement("p");
    progressEl.className = "checklist-progress";
    list.parentNode.insertBefore(progressEl, list);

    var resetEl = document.createElement("a");
    resetEl.href = "#";
    resetEl.className = "checklist-reset";
    resetEl.textContent = "↺ Limpar progresso desta checklist";
    list.parentNode.insertBefore(resetEl, list.nextSibling);

    boxes.forEach(function (box, index) {
      var key = storageKey(pagePath, index);
      if (safeGet(key) === "1") {
        box.checked = true;
      }
      box.addEventListener("change", function () {
        safeSet(key, box.checked ? "1" : "0");
        updateProgress(boxes, progressEl);
      });
    });

    resetEl.addEventListener("click", function (ev) {
      ev.preventDefault();
      boxes.forEach(function (box, index) {
        box.checked = false;
        safeRemove(storageKey(pagePath, index));
      });
      updateProgress(boxes, progressEl);
    });

    updateProgress(boxes, progressEl);
  }

  function decorate() {
    // Limpa uma execução anterior (idempotência — mesma preocupação de
    // nav-zones.js, importante se o Material navegar sem recarregar a
    // página inteira no futuro).
    document
      .querySelectorAll(".checklist-progress, .checklist-reset")
      .forEach(function (n) {
        n.remove();
      });

    var lists = document.querySelectorAll(".md-content .task-list");
    if (!lists.length) return;
    var pagePath = window.location.pathname;
    lists.forEach(function (list) {
      setupChecklist(list, pagePath);
    });
  }

  if (window.document$ && typeof window.document$.subscribe === "function") {
    window.document$.subscribe(decorate);
  } else if (document.readyState !== "loading") {
    decorate();
  } else {
    document.addEventListener("DOMContentLoaded", decorate);
  }
})();
