const rows = document.querySelectorAll(".reveal");
const buttons = document.querySelectorAll(".pay-btn");

// 🔥 FAST SCROLL ANIMATION
function animateRows() {
    const triggerBottom = window.innerHeight - 50;

    rows.forEach(row => {
        const top = row.getBoundingClientRect().top;

        if (top < triggerBottom) {
            row.classList.add("active"); // use CSS instead of inline style
        }
    });
}

// 💳 PAYMENT LOGIC
buttons.forEach(btn => {
    btn.addEventListener("click", () => {

        let id = btn.getAttribute("data-id");
        let balance = parseFloat(btn.getAttribute("data-balance")) || 0;

        if (!id) {
            alert("Booking ID missing ❌");
            return;
        }

        if (balance <= 0) {
            alert("Already Paid ✅");
            return;
        }

        window.location.href = "BalancePaymentServlet?id=" + id;
    });
});

// 🚀 EVENTS
window.addEventListener("load", animateRows);
window.addEventListener("scroll", animateRows);