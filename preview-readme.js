const statusNode = document.querySelector("#status");
const contentNode = document.querySelector("#content");

async function renderReadme() {
  if (location.protocol === "file:") {
    const port = window.__PREVIEW_README__.port;
    statusNode.textContent = `请运行 python -m http.server ${port}，不要直接用 file:// 打开`;
    return;
  }
  statusNode.textContent = "正在加载 README.md";
  try {
    const response = await fetch("./README.md", { cache: "no-store" });
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    contentNode.innerHTML = marked.parse(await response.text());
    statusNode.textContent = "README.md 已加载";
  } catch (error) {
    statusNode.textContent = `加载失败：${error.message}`;
  }
}

document.querySelector("#reload").addEventListener("click", renderReadme);
renderReadme();
