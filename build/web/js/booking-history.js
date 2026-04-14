// simple reveal animation
const rows = document.querySelectorAll(".booking-table tbody tr");

function revealRows() {
    const windowHeight = window.innerHeight;

    rows.forEach((row, index) => {
        const top = row.getBoundingClientRect().top;

        if (top < windowHeight - 50) {
            row.style.opacity = "1";
            row.style.transform = "translateY(0)";
            row.style.transition = `all 0.5s ease ${index * 0.1}s`;
        }
    });
}

// initial hidden state
rows.forEach(row => {
    row.style.opacity = "0";
    row.style.transform = "translateY(30px)";
});

window.addEventListener("scroll", revealRows);
window.addEventListener("load", revealRows);