///|
/// Scrolls the docs sidebar, not the page, so the link of the current page is in view.
/// The sidebar has its own scroll, so a deep page could otherwise start with its link
/// hidden. Only the part of the sidebar inside the viewport counts as visible. Without
/// JavaScript the sidebar keeps its top position and stays usable.
extern "js" fn reveal_current_nav() -> Unit =
  #| () => {
  #|   const nav = document.querySelector(".docs-sidebar");
  #|   const link = nav?.querySelector("a[aria-current='page']");
  #|   if (!link || nav.scrollHeight <= nav.clientHeight) return;
  #|   const box = nav.getBoundingClientRect();
  #|   const view = Math.min(nav.clientHeight, innerHeight - box.top);
  #|   const top = link.getBoundingClientRect().top - box.top;
  #|   if (top >= 0 && top + link.offsetHeight <= view) return;
  #|   nav.scrollTop += top - (view - link.offsetHeight) / 2;
  #| }
