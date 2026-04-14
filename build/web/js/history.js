window.onload = () => {
    document.querySelectorAll("tr").forEach((row, i) => {
        row.style.opacity = 0;
        setTimeout(() => {
            row.style.transition = "0.5s";
            row.style.opacity = 1;
        }, i * 100);
    });
};