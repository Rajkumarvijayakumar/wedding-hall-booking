/* reveal animation */

function reveal(){

var reveals=document.querySelectorAll(".reveal");

for(var i=0;i<reveals.length;i++){

var windowHeight=window.innerHeight;

var elementTop=reveals[i].getBoundingClientRect().top;

var elementVisible=100;

if(elementTop < windowHeight-elementVisible){

reveals[i].classList.add("active");

}

}

}

window.addEventListener("scroll",reveal);



/* number counter animation */

const counters=document.querySelectorAll(".stat-number");

counters.forEach(counter=>{

const update=()=>{

const target=+counter.getAttribute("data-target");

const count=+counter.innerText;

const speed=200;

const inc=target/speed;

if(count<target){

counter.innerText=Math.ceil(count+inc);

setTimeout(update,20);

}else{

counter.innerText=target;

}

};

update();

});