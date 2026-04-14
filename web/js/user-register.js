document.addEventListener("DOMContentLoaded", () => {

  const form = document.getElementById("registerForm");
  const btn = document.getElementById("registerBtn");

  form.addEventListener("submit", (e) => {
    e.preventDefault();

    btn.innerHTML = "<span>Creating Account...</span>";
    btn.style.transform = "scale(0.95)";

    setTimeout(() => {
      btn.style.transform = "scale(1)";
      btn.innerHTML = "<span>Welcome to JB Hall ✦</span>";
    }, 1500);
  });

});