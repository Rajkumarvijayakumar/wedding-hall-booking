const card = document.querySelector(".reveal");

window.addEventListener("load", () => {
    setTimeout(() => {
        card.style.opacity = "1";
        card.style.transform = "translateY(0)";
        card.style.transition = "all 0.6s ease";
    }, 200);
});