import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["searchInput", "results", "selectedList"]

  connect() {
    this.debounceTimer = null
    this.selectedIds = new Set()
  }

  search() {
    clearTimeout(this.debounceTimer)
    this.debounceTimer = setTimeout(() => this.fetchResults(), 200)
  }

  async fetchResults() {
    const q = this.searchInputTarget.value.trim()
    if (q.length < 1) {
      this.resultsTarget.innerHTML = ""
      this.resultsTarget.classList.add("clio-search-results-empty")
      return
    }
    try {
      const resp = await fetch(`/monuments/search?q=${encodeURIComponent(q)}`, {
        headers: { "Accept": "application/json" }
      })
      const data = await resp.json()
      this.renderResults(data)
    } catch (e) {
      this.resultsTarget.innerHTML = "<li class=\"clio-search-result-item clio-search-error\">Search failed.</li>"
    }
    this.resultsTarget.classList.remove("clio-search-results-empty")
  }

  renderResults(monuments) {
    if (monuments.length === 0) {
      this.resultsTarget.innerHTML = "<li class=\"clio-search-result-item clio-search-none\">No monuments found.</li>"
      return
    }
    this.resultsTarget.innerHTML = monuments.map(m => {
      const disabled = this.selectedIds.has(m.id) ? " disabled" : ""
      return `<li class="clio-search-result-item">
        <span class="clio-search-result-name">${this.escapeHtml(m.name)}</span>
        <button type="button" class="clio-search-result-add" data-monument-id="${m.id}" data-monument-name="${this.escapeAttr(m.name)}"${disabled}>Add</button>
      </li>`
    }).join("")
    this.resultsTarget.querySelectorAll(".clio-search-result-add").forEach(btn => {
      btn.addEventListener("click", (e) => this.addMonument(e))
    })
  }

  addMonument(event) {
    const btn = event.currentTarget
    if (btn.disabled) return
    const id = parseInt(btn.dataset.monumentId, 10)
    const name = btn.dataset.monumentName || `Monument #${id}`
    if (this.selectedIds.has(id)) return
    this.selectedIds.add(id)
    btn.disabled = true
    btn.textContent = "Added"

    const list = this.selectedListTarget
    const li = document.createElement("li")
    li.className = list.children.length > 0 ? "clio-log-monument clio-log-monument-divider" : "clio-log-monument"
    li.dataset.monumentId = id
    li.innerHTML = `
      <div class="clio-log-monument-row">
        <span class="clio-log-monument-name">${this.escapeHtml(name)}</span>
        <button type="button" class="clio-log-monument-remove" data-action="click->monument-search#removeMonument">−</button>
      </div>
      <input type="hidden" name="monument_ids[]" value="${id}">
    `
    list.appendChild(li)
    list.classList.remove("clio-selected-empty")
  }

  removeMonument(event) {
    const btn = event.currentTarget
    const row = btn.closest(".clio-log-monument")
    const id = parseInt(row.dataset.monumentId, 10)
    this.selectedIds.delete(id)
    row.remove()
    if (this.selectedListTarget.children.length === 0) {
      this.selectedListTarget.classList.add("clio-selected-empty")
    }
    const addBtns = this.resultsTarget.querySelectorAll(`.clio-search-result-add[data-monument-id="${id}"]`)
    addBtns.forEach(b => { b.disabled = false; b.textContent = "Add" })
  }

  escapeHtml(str) {
    const div = document.createElement("div")
    div.textContent = str
    return div.innerHTML
  }

  escapeAttr(str) {
    return str
      .replace(/&/g, "&amp;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
  }
}
