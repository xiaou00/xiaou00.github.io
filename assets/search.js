const search = document.querySelector("search");
const input = search.querySelector("input");
const empty = document.querySelector('[role="status"]');
const normalize = text => text.normalize("NFKC").toLowerCase().replace(/[\s$]/g, "");
const posts = Array.from(document.querySelectorAll("li"), item => ({
  item,
  link: item.querySelector("a"),
  tags: item.dataset.tags.split(" ").filter(Boolean),
  text: normalize(item.dataset.search + item.textContent),
}));

function filterPosts() {
  const query = normalize(input.value);
  const tag = query.replace(/^(?:tag|@)(?=.{4}$)/, "").toUpperCase();
  let count = 0;
  for (const { item, link, text, tags } of posts) {
    const match = tags.includes(tag);
    link.hash = match ? "tag-" + tag : "";
    item.hidden = !match && !text.includes(query);
    if (!item.hidden) count++;
  }
  empty.hidden = count > 0;
}

search.hidden = false;
input.addEventListener("input", filterPosts);
window.addEventListener("pageshow", filterPosts);
document.addEventListener("keydown", event => {
  if (event.isComposing || event.ctrlKey || event.altKey || event.metaKey) return;
  if (event.key === "/" && event.target !== input) {
    event.preventDefault();
    input.focus();
  } else if (event.key === "Escape" && event.target === input) {
    input.value = "";
    filterPosts();
    input.blur();
  }
});
