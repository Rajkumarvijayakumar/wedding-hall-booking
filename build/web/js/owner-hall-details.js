const reveals = document.querySelectorAll(".reveal");

window.addEventListener("scroll", () => {

reveals.forEach((el)=>{

const top = el.getBoundingClientRect().top;
const height = window.innerHeight;

if(top < height - 100){
el.style.opacity = "1";
el.style.transform = "translateY(0)";
}

});

});

reveals.forEach(el=>{
el.style.opacity="0";
el.style.transform="translateY(40px)";
el.style.transition="all 0.8s ease";
});