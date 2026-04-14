document.addEventListener("DOMContentLoaded", () => {

  const card = document.querySelector(".card");

  card.style.opacity = "0";
  card.style.transform = "translate(-50%, -60%)";

  setTimeout(() => {
    card.style.transition = "all 0.6s ease";
    card.style.opacity = "1";
    card.style.transform = "translate(-50%, -50%)";
  }, 200);

});