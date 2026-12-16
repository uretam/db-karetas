document.querySelectorAll("form[data-confirm]").forEach((form) => {
  form.addEventListener("submit", (event) => {
    if (!window.confirm(form.dataset.confirm)) event.preventDefault();
  });
});

const search = document.getElementById("search");
if (search) {
  const filters = Array.from(document.querySelectorAll("[data-filter]"));
  const rows = Array.from(document.querySelectorAll("[data-group]"));
  const empty = document.getElementById("empty-events");
  let group = "all";

  function normalize(text) {
    return text.normalize("NFD").replace(/\p{Diacritic}/gu, "").toLocaleLowerCase("es");
  }

  function filterEvents() {
    const query = normalize(search.value.trim());
    let visible = 0;
    rows.forEach((row) => {
      row.hidden = (group !== "all" && row.dataset.group !== group)
        || !normalize(row.dataset.search).includes(query);
      if (!row.hidden) visible += 1;
    });
    empty.hidden = visible > 0;
  }

  filters.forEach((filter) => {
    filter.addEventListener("click", () => {
      group = filter.dataset.filter;
      filters.forEach((button) => button.setAttribute("aria-pressed", button === filter));
      filterEvents();
    });
  });
  search.addEventListener("input", filterEvents);
}
