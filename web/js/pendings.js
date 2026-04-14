// Scroll animation
window.addEventListener("scroll", reveal);

function reveal() {
    let cards = document.querySelectorAll(".card");

    for (let i = 0; i < cards.length; i++) {
        let windowHeight = window.innerHeight;
        let elementTop = cards[i].getBoundingClientRect().top;

        if (elementTop < windowHeight - 100) {
            cards[i].classList.add("show");
        }
    }
}

// Load animation
window.onload = () => {
    reveal();
};