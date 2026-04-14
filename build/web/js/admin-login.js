document.addEventListener("DOMContentLoaded", () => {

  const form = document.getElementById("loginForm");
  const btn = document.getElementById("loginBtn");

  form.addEventListener("submit", (e) => {
    e.preventDefault();

    btn.innerHTML = "<span>Authenticating...</span>";
    btn.style.transform = "scale(0.95)";

    setTimeout(() => {
      btn.style.transform = "scale(1)";
      btn.innerHTML = "<span>Access Granted ✦</span>";

      setTimeout(() => {
        document.body.style.opacity = "0";
        document.body.style.transition = "opacity 0.6s ease";
      }, 800);

    }, 1500);

  });

});