import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  openModal(event) {
    // Find the modal within this card's li element
    const li = this.element;
    const modal = li.querySelector('[data-controller="modal"]');

    if (modal) {
      modal.classList.remove("hidden");
      modal.classList.add("flex");
      document.body.style.overflow = "hidden";
    }
  }
}
