// card entrance animation
const cards = document.querySelectorAll(".booking-card");

cards.forEach((card, i) => {
    card.style.opacity = "0";
    card.style.transform = "translateY(40px)";

    setTimeout(() => {
        card.style.transition = "0.6s";
        card.style.opacity = "1";
        card.style.transform = "translateY(0)";
    }, i * 150);
});

// floating glow particles
for (let i = 0; i < 15; i++) {
    let glow = document.createElement("div");

    glow.style.position = "absolute";
    glow.style.width = "6px";
    glow.style.height = "6px";
    glow.style.background = "#c9a84c";
    glow.style.borderRadius = "50%";

    glow.style.left = Math.random()*100 + "%";
    glow.style.top = Math.random()*100 + "%";

    glow.style.opacity = "0.3";

    glow.style.animation = `floatGlow ${4 + Math.random()*4}s infinite`;

    document.body.appendChild(glow);
}

// keyframe inject
const style = document.createElement("style");
style.innerHTML = `
@keyframes floatGlow {
    0% { transform: translateY(0); opacity: 0.2; }
    50% { opacity: 1; }
    100% { transform: translateY(-120px); opacity: 0; }
}
`;
document.head.appendChild(style);