/* =========================================================================
   nav-zones.js — colore as duas seções de referência do menu lateral, uma
   por aba do app (ver CLAUDE.md §11):
   - Aba Coleta   (verde-floresta, nav-flow-1)
   - Aba Conversão (teal, nav-flow-2)

   Reescrito em 2026-09-21: até então detectava um "fluxo" de passos
   numerados ("1. Preparando a planilha" etc., ver histórico em §8.5/§8.8),
   com rótulo de zona "Teste o fluxo" e abertura automática na primeira
   visita (fazia sentido para um passo a passo sequencial). Essa zona
   numerada saiu do nav -- o passo a passo agora vive só no Guia rápido, em
   formato de checklist. O que sobra são duas seções de REFERÊNCIA (sem
   ordem obrigatória entre si), por isso: detecção por rótulo EXATO ("Aba
   Coleta"/"Aba Conversão", não mais prefixo numérico), sem rótulo de zona
   acima delas (o próprio nome do item já diz do que se trata) e sem abrir
   sozinho na primeira visita (não é mais um passo a passo a seguir em
   ordem, é referência a consultar sob demanda).

   Idempotente: pode rodar várias vezes sem duplicar classes. Puro DOM +
   classes CSS (estilos em assets/stylesheets/extra.css) — funciona offline.
   ========================================================================= */
(function () {
  var SECTION_LABELS = ["Aba Coleta", "Aba Conversão"];

  function labelText(item) {
    var node = item.querySelector(":scope > .md-nav__link, :scope > label");
    return node ? node.textContent.trim() : "";
  }

  function decorate() {
    var lists = document.querySelectorAll(
      ".md-sidebar--primary .md-nav--primary > .md-nav__list"
    );
    lists.forEach(function (list) {
      var items = Array.prototype.slice.call(list.children).filter(function (el) {
        return el.classList && el.classList.contains("md-nav__item");
      });

      items.forEach(function (el) {
        // Idempotência: limpa classes de uma execução anterior antes de
        // reaplicar.
        el.classList.remove("nav-flow", "nav-flow-1", "nav-flow-2");
      });

      items.forEach(function (el) {
        var idx = SECTION_LABELS.indexOf(labelText(el));
        if (idx === -1) return;
        el.classList.add("nav-flow", "nav-flow-" + (idx + 1));
      });
    });
  }

  // document$ é o observable do Material (compatível com instant loading);
  // fallback para DOMContentLoaded quando ele não existir.
  if (window.document$ && typeof window.document$.subscribe === "function") {
    window.document$.subscribe(decorate);
  } else if (document.readyState !== "loading") {
    decorate();
  } else {
    document.addEventListener("DOMContentLoaded", decorate);
  }
})();
