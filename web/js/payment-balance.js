// REVEAL ON SCROLL
const reveals = document.querySelectorAll(".card");

window.addEventListener("load", () => {
    reveals.forEach(el => el.classList.add("active"));
});