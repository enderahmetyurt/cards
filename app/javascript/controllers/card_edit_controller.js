import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["display", "edit", "input"];

  connect() {
    this.displayTarget.addEventListener("click", () => this.enableEdit());
  }

  enableEdit() {
    this.displayTarget.classList.add("hidden");
    this.editTarget.classList.remove("hidden");
    this.inputTarget.focus();
    this.inputTarget.select();

    this.onBlur = () => this.saveEdit();
    this.onKeydown = (e) => this.handleKeydown(e);

    this.inputTarget.addEventListener("blur", this.onBlur);
    this.inputTarget.addEventListener("keydown", this.onKeydown);
  }

  disableEdit() {
    this.displayTarget.classList.remove("hidden");
    this.editTarget.classList.add("hidden");
    if (this.onBlur) {
      this.inputTarget.removeEventListener("blur", this.onBlur);
      this.inputTarget.removeEventListener("keydown", this.onKeydown);
    }
  }

  saveEdit() {
    const cardId = this.element.id.split("_").pop();
    const title = this.inputTarget.value;

    fetch(`/cards/${cardId}`, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]')
          .content,
      },
      body: JSON.stringify({ title: title }),
    })
      .then((response) => response.text())
      .then((html) => {
        Turbo.renderStreamMessage(html);
      })
      .catch((error) => console.error("Error:", error));
  }

  handleKeydown(e) {
    if (e.key === "Enter") {
      e.preventDefault();
      this.saveEdit();
    }
    if (e.key === "Escape") {
      e.preventDefault();
      this.disableEdit();
    }
  }
}
