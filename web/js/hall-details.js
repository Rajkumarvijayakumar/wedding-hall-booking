const reveals = document.querySelectorAll(".reveal");

function reveal(){

reveals.forEach(el=>{

const windowHeight = window.innerHeight;
const elementTop = el.getBoundingClientRect().top;

if(elementTop < windowHeight - 100){

el.style.opacity = "1";
el.style.transform = "translateY(0)";

}

});

}

reveals.forEach(el=>{
el.style.opacity = "0";
el.style.transform = "translateY(40px)";
el.style.transition = "all 0.8s ease";
});

window.addEventListener("scroll", reveal);
reveal();