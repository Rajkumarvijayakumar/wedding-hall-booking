//document.addEventListener("DOMContentLoaded", () => {
//
//  const form = document.getElementById("registerForm");
//  const btn = document.getElementById("registerBtn");
//  const fileInput = document.getElementById("fileInput");
//  const fileLabel = document.getElementById("fileLabel");
//
//  /* File Upload Animation */
//  fileInput.addEventListener("change", () => {
//    if(fileInput.files.length > 0){
//      fileLabel.textContent = "Document Selected ✦";
//      fileLabel.style.color = "#c9a84c";
//    }
//  });
//
//  /* Submit Animation */
//  form.addEventListener("submit", (e) => {
//    e.preventDefault();
//
//    btn.innerHTML = "<span>Submitting...</span>";
//    btn.style.transform = "scale(0.95)";
//
//    setTimeout(() => {
//      btn.style.transform = "scale(1)";
//      btn.innerHTML = "<span>Registration Submitted ✦</span>";
//    }, 1500);
//  });
//
//});