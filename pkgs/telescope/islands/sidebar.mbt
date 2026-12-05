///|
/// Scrolls the docs sidebar, not the page, so the link of the current page is in view.
/// The sidebar has its own scroll, so a deep page could otherwise start with its link
/// hidden. Without JavaScript the sidebar keeps its top position and stays usable.
extern "js" fn reveal_current_nav() -> Unit =
  #| () => {
  #|   const nav = document.querySelector(".docs-sidebar");
  #|   const link = nav?.querySelector("a[aria-current='page']");
  #|   if (!link || nav.scrollHeight <= nav.clientHeight) return;
  #|   const top = link.getBoundingClientRect().top - nav.getBoundingClientRect().top;
  #|   if (top >= 0 && top + link.offsetHeight <= nav.clientHeight) return;
  #|   nav.scrollTop += top - (nav.clientHeight - link.offsetHeight) / 2;
  #| }
