document.addEventListener("DOMContentLoaded", () => {

  const reveals = document.querySelectorAll(".reveal");

  const observer = new IntersectionObserver((entries)=>{
    entries.forEach(entry=>{
      if(entry.isIntersecting){
        entry.target.classList.add("active");
      }
    });
  }, {threshold:0.2});

  reveals.forEach(r=>observer.observe(r));

});


// ✅ VALIDATION
function validateForm() {

    let location = document.getElementById("location");
    let sitting = document.getElementById("sittingCapacity");
    let dining = document.getElementById("diningCapacity");
    let amount = document.getElementById("amount");
    let hallImage = document.getElementById("hallImage");
    let errorMsg = document.getElementById("errorMsg");

    errorMsg.innerHTML = "";

    if (location.value.trim() === "") {
        errorMsg.innerHTML = "Please enter location";
        location.focus();
        return false;
    }

    if (sitting.value.trim() === "") {
        errorMsg.innerHTML = "Please enter sitting capacity";
        sitting.focus();
        return false;
    }

    if (dining.value.trim() === "") {
        errorMsg.innerHTML = "Please enter dining capacity";
        dining.focus();
        return false;
    }

    if (amount.value.trim() === "") {
        errorMsg.innerHTML = "Please enter hall rent amount";
        amount.focus();
        return false;
    }

    if (hallImage.value === "") {
        errorMsg.innerHTML = "Please upload hall main image";
        return false;
    }

    return true;
}