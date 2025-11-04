import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  close(event) {
    event.stopPropagation();
    this.element.classList.add("hidden");
    this.element.classList.remove("flex");
    document.body.style.overflow = "auto";
  }

  handleBackdropClick(event) {
    // Close if clicking directly on the backdrop (not the content)
    if (event.target === this.element) {
      this.close(event);
    }
  }

  handleEscapeKey(event) {
    if (event.key === "Escape" && !this.element.classList.contains("hidden")) {
      this.element.classList.add("hidden");
      this.element.classList.remove("flex");
      document.body.style.overflow = "auto";
    }
  }

  connect() {
    // Handle backdrop clicks
    this.element.addEventListener("click", (e) => this.handleBackdropClick(e));

    // Handle escape key
    this.escapeListener = (e) => this.handleEscapeKey(e);
    document.addEventListener("keydown", this.escapeListener);
  }

  disconnect() {
    document.removeEventListener("keydown", this.escapeListener);
  }
}
