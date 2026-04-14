// Floating particles
const body = document.body;

for (let i = 0; i < 20; i++) {
    let dot = document.createElement("div");
    dot.className = "dot";

    dot.style.position = "absolute";
    dot.style.width = "6px";
    dot.style.height = "6px";
    dot.style.background = "rgba(201,168,76,0.5)";
    dot.style.borderRadius = "50%";

    dot.style.left = Math.random() * 100 + "%";
    dot.style.top = Math.random() * 100 + "%";

    dot.style.animation = `moveDot ${5 + Math.random()*5}s linear infinite`;

    document.body.appendChild(dot);
}

// animation style inject
const style = document.createElement("style");
style.innerHTML = `
@keyframes moveDot {
    0% { transform: translateY(0); opacity: 0.2; }
    50% { opacity: 1; }
    100% { transform: translateY(-100px); opacity: 0; }
}
`;
document.head.appendChild(style);